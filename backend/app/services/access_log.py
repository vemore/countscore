"""One parsable access-log line per request, on stdout, with the real client address.

uvicorn's own access log is off (``uvicorn.access`` at WARNING in ``app/main.py``) and could
not name the client anyway: behind Web Station every peer is the Docker gateway, and uvicorn
does not know ``CF-Connecting-IP``. This middleware is the outermost one, so it sees the raw
TCP peer and resolves the address with ``log_client_ip`` (``app/services/trusted_proxy.py``);
it changes nothing the rate limiters or routes see.

Line format, logfmt, fields always in this order and none ever quoted::

    ts=2026-12-20T09:30:00.123Z ip=203.0.113.9 method=GET path=/health status=200 \
        duration_ms=1.2 host=countscore.example cf=0

(one line; wrapped here)

``host`` is the ``Host`` header, lower-cased, without port (``-`` when absent, ``invalid`` when
it is not made of host characters): the entry point the visitor used. ``cf`` is 1 when a
``CF-Connecting-IP`` header is present, whoever wrote it: on a hostname that bypasses
Cloudflare a client can send it too, so ``cf=1`` is "came with the header", not proof that
Cloudflare was crossed. Those are the only headers ever read for the log besides the address
resolution of ``log_client_ip``.

A request refused for who it is, or for how often, adds a second line, at WARNING::

    ts=... ip=203.0.113.9 event=auth_fail reason=bad_secret path=/sync/pull
    ts=... ip=203.0.113.9 event=rate_limit reason=ip path=/groups/join

``auth_fail``: a 401, or a handshake or share-link refusal that called ``mark_refusal``.
``rate_limit``: any 429. ``reason`` is a short code from the raising site (``mark_refusal``),
never a token or a device id; a 401 or 429 nobody labelled gets ``unspecified``.

What is deliberately **not** in it: the query string (the WebSocket ticket travels there), any
header (``Authorization`` carries the device token), any body (``share_token`` is in bodies).
The path is percent-encoded so a crafted URL cannot add a space or a line break and forge a
second field or line. A WebSocket is one line, written when it ends: method ``WS``, status
101 when accepted, 403 when refused at the handshake.
"""

from __future__ import annotations

import ipaddress
import logging
import re
import sys
import time
from datetime import UTC, datetime
from urllib.parse import quote

from starlette.requests import HTTPConnection
from starlette.types import ASGIApp, Message, Receive, Scope, Send

from app.services.trusted_proxy import log_client_ip

LOGGER_NAME = "countscore.access"
_MAX_PATH = 512
_METHOD_OK = frozenset("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
_HOST_OK = re.compile(r"^[a-z0-9._:-]{1,253}$")
_REASON_KEY = "log_refusal_reason"


def mark_refusal(conn: HTTPConnection, reason: str) -> None:
    """Name why this request is about to be refused, for the access log's event line.

    ``reason`` is a fixed short code. Call it before raising: the middleware reads it once
    the response status is known. Never pass anything derived from a token or a device id.
    """
    conn.scope.setdefault("state", {})[_REASON_KEY] = reason


def _host(headers: list[tuple[bytes, bytes]]) -> str:
    raw = next((v for k, v in headers if k.lower() == b"host"), None)
    if raw is None:
        return "-"
    host = raw.decode("latin1").strip().lower()
    if host.startswith("["):  # [v6]:port
        host = host[1:].split("]", 1)[0]
    elif host.count(":") == 1:  # name:port, or v4:port
        host = host.split(":", 1)[0]
    return host if _HOST_OK.match(host) else "invalid"


def setup_access_log() -> None:
    """Send the access logger to stdout, bare (the line carries its own timestamp). Idempotent."""
    logger = logging.getLogger(LOGGER_NAME)
    if any(getattr(h, "_countscore_access", False) for h in logger.handlers):
        return
    handler = logging.StreamHandler(sys.stdout)
    handler._countscore_access = True  # type: ignore[attr-defined]
    handler.setFormatter(logging.Formatter("%(message)s"))
    logger.addHandler(handler)
    logger.setLevel(logging.INFO)
    logger.propagate = False  # not a second time through the root logger's stderr handler


class AccessLogMiddleware:
    def __init__(
        self,
        app: ASGIApp,
        trusted_ips: list[str],
        cloudflare_ranges: list[str] | None = None,
    ) -> None:
        self.app = app
        self.trusted = frozenset(trusted_ips)
        self.cloudflare = tuple(
            ipaddress.ip_network(r, strict=False) for r in (cloudflare_ranges or [])
        )

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        if scope["type"] not in ("http", "websocket"):
            await self.app(scope, receive, send)
            return
        started = time.perf_counter()
        scope.setdefault("state", {})  # shared with request.state, see mark_refusal
        status_code = 500  # what the client gets if the app raises before answering

        async def send_wrapper(message: Message) -> None:
            nonlocal status_code
            if message["type"] == "http.response.start":
                status_code = message["status"]
            elif message["type"] == "websocket.accept":
                status_code = 101
            elif message["type"] == "websocket.close" and status_code != 101:
                status_code = 403
            await send(message)

        try:
            await self.app(scope, receive, send_wrapper)
        finally:
            self._emit(scope, status_code, (time.perf_counter() - started) * 1000)

    def _emit(self, scope: Scope, status_code: int, duration_ms: float) -> None:
        peer = scope.get("client")
        headers = scope.get("headers", [])
        ip = log_client_ip(peer[0] if peer else "", headers, self.trusted, self.cloudflare)
        method = "WS" if scope["type"] == "websocket" else str(scope.get("method", ""))
        if not method or not set(method) <= _METHOD_OK or len(method) > 16:
            method = "-"
        path = quote(str(scope.get("path", "")), safe="/")[:_MAX_PATH] or "/"
        ts = datetime.now(UTC).isoformat(timespec="milliseconds").replace("+00:00", "Z")
        cf = int(any(k.lower() == b"cf-connecting-ip" for k, _ in headers))
        logger = logging.getLogger(LOGGER_NAME)
        logger.info(
            "ts=%s ip=%s method=%s path=%s status=%d duration_ms=%.1f host=%s cf=%d",
            ts,
            ip,
            method,
            path,
            status_code,
            duration_ms,
            _host(headers),
            cf,
        )
        reason = scope.get("state", {}).get(_REASON_KEY)
        event = None
        if status_code == 429:
            event = "rate_limit"
        elif (
            status_code == 401
            or (reason and scope["type"] == "websocket")
            or (reason and status_code == 404)
        ):
            event = "auth_fail"
        if event:
            logger.warning(
                "ts=%s ip=%s event=%s reason=%s path=%s",
                ts,
                ip,
                event,
                reason or "unspecified",
                path,
            )
