"""The access log: one parsable line per request, with an address that cannot be forged."""

from __future__ import annotations

import logging
import re

import pytest

from app.services.access_log import LOGGER_NAME, AccessLogMiddleware, setup_access_log

GATEWAY = "172.28.87.1"
CF_RANGES = ["173.245.48.0/20", "2400:cb00::/32"]
_BOGUS_SHARE = "00000000-0000-0000-0000-000000000000"
LINE = re.compile(
    r"^ts=\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d\.\d{3}Z ip=(?P<ip>\S+) method=(?P<method>\S+) "
    r"path=(?P<path>\S+) status=(?P<status>\d+) duration_ms=\d+\.\d host=\S+ cf=[01]$"
)


class _Capture(logging.Handler):
    def __init__(self) -> None:
        super().__init__()
        self.lines: list[str] = []

    def emit(self, record: logging.LogRecord) -> None:
        self.lines.append(record.getMessage())


@pytest.fixture
def lines():
    logger = logging.getLogger(LOGGER_NAME)
    handler = _Capture()
    logger.addHandler(handler)
    logger.setLevel(logging.INFO)
    yield handler.lines
    logger.removeHandler(handler)


async def _ok(scope, receive, send):
    await send({"type": "http.response.start", "status": 204, "headers": []})
    await send({"type": "http.response.body", "body": b""})


async def _call(
    headers: dict[str, str] | list[tuple[str, str]],
    peer: str = GATEWAY,
    path: str = "/health",
    *,
    app=_ok,
    ranges=CF_RANGES,
    trusted=(GATEWAY,),
) -> None:
    pairs = headers.items() if isinstance(headers, dict) else headers
    scope = {
        "type": "http",
        "method": "GET",
        "path": path,
        "query_string": b"",
        "client": (peer, 50000),
        "headers": [(k.lower().encode(), v.encode()) for k, v in pairs],
    }
    middleware = AccessLogMiddleware(app, trusted_ips=list(trusted), cloudflare_ranges=ranges)

    async def receive():
        return {"type": "http.request", "body": b""}

    async def send(message):
        pass

    await middleware(scope, receive, send)


def _only(lines: list[str]) -> dict[str, str]:
    lines = [x for x in lines if " event=" not in x]
    assert len(lines) == 1, lines
    m = LINE.match(lines[0])
    assert m, lines[0]
    return m.groupdict()


async def test_line_has_ip_method_path_status_duration(lines):
    await _call({"X-Real-IP": "203.0.113.9"}, path="/groups/join")

    assert _only(lines) == {
        "ip": "203.0.113.9",
        "method": "GET",
        "path": "/groups/join",
        "status": "204",
    }


async def test_cf_connecting_ip_wins_behind_a_cloudflare_edge(lines):
    await _call({"X-Real-IP": "173.245.48.7", "CF-Connecting-IP": "198.51.100.23"})

    assert _only(lines)["ip"] == "198.51.100.23"


async def test_cf_connecting_ip_from_a_direct_client_is_not_believed(lines):
    """Web Station passes CF-Connecting-IP through: only an edge's X-Real-IP unlocks it."""
    await _call({"X-Real-IP": "203.0.113.9", "CF-Connecting-IP": "10.9.9.9"})

    assert _only(lines)["ip"] == "203.0.113.9"


async def test_cf_connecting_ip_is_never_read_without_ranges(lines):
    await _call({"X-Real-IP": "173.245.48.7", "CF-Connecting-IP": "198.51.100.23"}, ranges=[])

    assert _only(lines)["ip"] == "173.245.48.7"


async def test_forged_headers_from_an_untrusted_peer_are_ignored(lines):
    forged = {
        "X-Real-IP": "1.1.1.1",
        "CF-Connecting-IP": "2.2.2.2",
        "X-Forwarded-For": "3.3.3.3",
    }
    await _call(forged, peer="198.51.100.77")

    assert _only(lines)["ip"] == "198.51.100.77"


async def test_forged_headers_with_no_trusted_proxy_configured_are_ignored(lines):
    await _call({"X-Real-IP": "1.1.1.1"}, trusted=())

    assert _only(lines)["ip"] == GATEWAY


async def test_no_header_from_the_gateway_logs_the_gateway(lines):
    await _call({})

    assert _only(lines)["ip"] == GATEWAY


@pytest.mark.parametrize("value", ["", "not-an-ip", "1.2.3.4, 5.6.7.8"])
async def test_a_malformed_x_real_ip_falls_back_to_the_peer(lines, value):
    await _call({"X-Real-IP": value})

    assert _only(lines)["ip"] == GATEWAY


async def test_ipv6_client_is_logged_in_full_and_canonical(lines):
    await _call({"X-Real-IP": "2001:0DB8:0:0:0:0:0:1"})

    assert _only(lines)["ip"] == "2001:db8::1"


async def test_ipv6_behind_a_cloudflare_edge(lines):
    await _call({"X-Real-IP": "2400:cb00::1", "CF-Connecting-IP": "2001:db8::42"})

    assert _only(lines)["ip"] == "2001:db8::42"


async def test_ipv6_peer_and_ipv4_mapped_peer(lines):
    await _call({}, peer="2001:db8::5", trusted=())
    await _call({}, peer="::ffff:192.0.2.8", trusted=())

    assert [LINE.match(x)["ip"] for x in lines] == ["2001:db8::5", "192.0.2.8"]  # type: ignore[index]


async def test_x_forwarded_for_fallback_takes_the_last_untrusted_hop(lines):
    """Only without X-Real-IP; the leftmost, client-written hop is never the answer."""
    await _call({"X-Forwarded-For": "6.6.6.6, 203.0.113.9, 172.28.87.1"})

    assert _only(lines)["ip"] == "203.0.113.9"


async def test_x_forwarded_for_fallback_spans_repeated_headers_and_ipv6(lines):
    await _call([("X-Forwarded-For", "6.6.6.6"), ("X-Forwarded-For", "2001:db8::7")])

    assert _only(lines)["ip"] == "2001:db8::7"


async def test_x_forwarded_for_with_garbage_last_hop_falls_back_to_the_peer(lines):
    await _call({"X-Forwarded-For": "203.0.113.9, <script>"})

    assert _only(lines)["ip"] == GATEWAY


async def test_x_real_ip_beats_x_forwarded_for(lines):
    await _call({"X-Real-IP": "203.0.113.9", "X-Forwarded-For": "6.6.6.6"})

    assert _only(lines)["ip"] == "203.0.113.9"


async def test_path_is_encoded_so_it_cannot_forge_a_field_or_a_line(lines):
    await _call({}, path="/x status=200\nts=1 ip=9.9.9.9 method=GET")

    assert len(lines) == 1 and "\n" not in lines[0]
    assert _only(lines)["path"] == "/x%20status%3D200%0Ats%3D1%20ip%3D9.9.9.9%20method%3DGET"


async def test_a_raising_app_is_logged_as_500_and_still_raises(lines):
    async def boom(scope, receive, send):
        raise RuntimeError("x")

    with pytest.raises(RuntimeError):
        await _call({}, app=boom)

    assert _only(lines)["status"] == "500"


async def test_websocket_is_one_line_with_status_101_or_403(lines):
    async def accepted(scope, receive, send):
        await send({"type": "websocket.accept"})
        await send({"type": "websocket.close", "code": 1000})

    async def refused(scope, receive, send):
        await send({"type": "websocket.close", "code": 1008})

    for app in (accepted, refused):
        scope = {"type": "websocket", "path": "/sync/stream", "client": (GATEWAY, 1), "headers": []}
        mw = AccessLogMiddleware(app, trusted_ips=[GATEWAY])
        await mw(scope, None, lambda m: _noop())  # type: ignore[arg-type]

    got = [LINE.match(x).groupdict() for x in lines]  # type: ignore[union-attr]
    assert [(g["method"], g["status"]) for g in got] == [("WS", "101"), ("WS", "403")]


async def _noop() -> None:
    return None


async def test_nothing_secret_reaches_the_line(client, lines):
    """Query string (WS ticket), Authorization (device token), body (share_token): none logged."""
    secret = "s3cr3t-token-value"
    await client.post(
        "/groups/join?ticket=" + secret,
        headers={"Authorization": f"Bearer {secret}"},
        json={"share_token": secret, "device_label": "d"},
    )

    line = _only(lines)
    assert secret not in lines[0]
    assert line["path"] == "/groups/join" and line["method"] == "POST"


async def test_create_app_logs_a_real_request(client, lines):
    r = await client.get("/health", headers={"X-Real-IP": "1.1.1.1"})

    assert r.status_code == 200
    got = _only(lines)
    # The test peer is not a trusted proxy (TRUSTED_PROXY_IPS is empty in tests).
    assert got["ip"] == "127.0.0.1" and got["status"] == "200" and got["path"] == "/health"


def test_setup_is_idempotent_and_writes_to_stdout(capsys):
    logger = logging.getLogger(LOGGER_NAME)
    before = list(logger.handlers)
    try:
        setup_access_log()
        setup_access_log()
        added = [h for h in logger.handlers if h not in before]
        assert len(added) == 1
        logger.info("hello")
        assert capsys.readouterr().out == "hello\n"
    finally:
        for h in logger.handlers[:]:
            if h not in before:
                logger.removeHandler(h)
        logger.propagate = True


# --- host= and cf= ----------------------------------------------------------------------


@pytest.mark.parametrize(
    ("raw", "expected"),
    [
        ("countscore.vemore.fr.eu.org", "countscore.vemore.fr.eu.org"),
        ("CountScore.Ombivince.Synology.me:443", "countscore.ombivince.synology.me"),
        ("127.0.0.1:8087", "127.0.0.1"),
        ("[2001:db8::1]:8087", "2001:db8::1"),
        ("evil host\tx", "invalid"),
        ("a" * 300, "invalid"),
        ("", "invalid"),
    ],
)
async def test_host_is_lowercase_without_port_and_sanitised(lines, raw, expected):
    await _call({"Host": raw})

    assert lines[0].endswith(f" host={expected} cf=0")


async def test_missing_host_is_a_dash(lines):
    await _call({})

    assert lines[0].endswith(" host=- cf=0")


async def test_cf_is_1_when_the_header_is_present_whatever_its_value(lines):
    await _call({"Host": "a.example", "CF-Connecting-IP": "garbage"})
    await _call({"Host": "a.example"})

    assert [x.rsplit(" ", 1)[1] for x in lines] == ["cf=1", "cf=0"]


async def test_the_existing_fields_keep_their_order(lines):
    await _call({"Host": "a.example"})

    keys = [kv.split("=")[0] for kv in lines[0].split(" ")]
    assert keys == ["ts", "ip", "method", "path", "status", "duration_ms", "host", "cf"]


async def test_no_other_header_value_reaches_the_line(lines):
    await _call({"Host": "a.example", "Authorization": "Bearer s3cr3t", "Cookie": "s3cr3t"})

    assert "s3cr3t" not in lines[0]


# --- event lines ------------------------------------------------------------------------

EVENT = re.compile(
    r"^ts=\S+ ip=(?P<ip>\S+) event=(?P<event>\S+) reason=(?P<reason>\S+) path=(?P<path>\S+)$"
)


def _events(lines: list[str]) -> list[dict[str, str]]:
    return [m.groupdict() for x in lines if (m := EVENT.match(x))]


async def test_a_429_is_an_event_line_at_warning(client, lines):
    for _ in range(6):
        r = await client.post(
            "/groups/join", json={"share_token": _BOGUS_SHARE, "device_label": "d"}
        )
    assert r.status_code == 429

    assert _events(lines)[-1] == {
        "ip": "127.0.0.1",
        "event": "rate_limit",
        "reason": "ip",
        "path": "/groups/join",
    }


async def test_a_bad_share_token_is_auth_fail_share_token(client, lines):
    r = await client.post("/groups/join", json={"share_token": _BOGUS_SHARE, "device_label": "d"})

    assert r.status_code == 404
    assert _events(lines) == [
        {"ip": "127.0.0.1", "event": "auth_fail", "reason": "share_token", "path": "/groups/join"}
    ]


@pytest.mark.parametrize(
    ("headers", "reason"),
    [
        ({}, "missing_token"),
        ({"Authorization": "Bearer "}, "empty_token"),
        ({"Authorization": "Bearer junk"}, "malformed_token"),
        ({"Authorization": "Bearer " + "0" * 32 + ".secretvalue"}, "unknown_device"),
    ],
)
async def test_device_token_failures_carry_a_short_reason_and_no_secret(
    client, lines, headers, reason
):
    r = await client.get("/sync/pull", headers=headers)

    assert r.status_code == 401
    assert [e["reason"] for e in _events(lines)] == [reason]
    assert all("secretvalue" not in x and "0" * 32 not in x for x in lines)


async def test_a_wrong_secret_for_a_real_device(client, lines):
    created = (await client.post("/groups", json={"name": "g", "device_label": "d"})).json()
    token = created["device"]["token"]
    lines.clear()

    bad = token.split(".")[0] + ".wrongsecret"
    assert (
        await client.get("/sync/pull", headers={"Authorization": f"Bearer {bad}"})
    ).status_code == 401

    assert [e["reason"] for e in _events(lines)] == ["bad_secret"]
    assert token not in "".join(lines) and created["device"]["id"] not in "".join(lines)


async def test_a_successful_request_has_no_event_line(client, lines):
    await client.get("/health")

    assert _events(lines) == []


async def test_a_refused_websocket_handshake_is_an_auth_fail(lines):
    async def refuse(scope, receive, send):
        from starlette.websockets import WebSocket

        from app.services.access_log import mark_refusal

        mark_refusal(WebSocket(scope, receive, send), "ws_ticket")
        await send({"type": "websocket.close", "code": 1008})

    scope = {"type": "websocket", "path": "/sync/stream", "client": (GATEWAY, 1), "headers": []}
    await AccessLogMiddleware(refuse, trusted_ips=[GATEWAY])(scope, None, lambda m: _noop())  # type: ignore[arg-type]

    assert _events(lines) == [
        {"ip": GATEWAY, "event": "auth_fail", "reason": "ws_ticket", "path": "/sync/stream"}
    ]
