"""Resolve the real client address behind the reverse proxy — and only behind it.

Synology Web Station reaches the API through the published port, so inside the container
every request comes from the compose network's gateway. Its portal config sets
``X-Real-IP $remote_addr`` and ``X-Forwarded-Proto $scheme``, but it does **not** set
``X-Forwarded-For``: that header reaches the app exactly as the client wrote it. So:

- ``X-Forwarded-For`` is never read, by the app or by uvicorn (``--no-proxy-headers`` in
  docker-compose.prod.yml). Trusting it — leftmost hop or rightmost — lets a client pick
  its own rate-limit bucket. That was the 2026-09-13 finding, and its first fix
  (``FORWARDED_ALLOW_IPS``) failed in production for exactly this reason.
- ``X-Real-IP`` and ``X-Forwarded-Proto`` are believed only when the TCP peer is one of
  ``TRUSTED_PROXY_IPS``. Web Station overwrites ``X-Real-IP`` with the address it accepted
  the connection from, so a client cannot choose it; a caller reaching the port without
  the proxy is not a trusted peer, so its headers are ignored.

Behind Cloudflare's proxy, the address Web Station accepted the connection from is a
Cloudflare edge, so every visitor would share a handful of buckets. When — and only when —
the vouched-for ``X-Real-IP`` falls in one of ``CLOUDFLARE_IP_RANGES``, the client is read
from ``CF-Connecting-IP``, which Cloudflare overwrites on every request. A caller reaching
the NAS directly cannot claim a Cloudflare address, since Web Station sets ``X-Real-IP``
itself; empty ranges (the default) never read that header.

After this middleware ``request.client.host`` is the address to rate-limit on, and
``client_ip()`` needs nothing else. See .llmwiki/Security.md.
"""

from __future__ import annotations

import contextlib
import ipaddress

from starlette.types import ASGIApp, Receive, Scope, Send

_SCHEMES = {"http": ("http", "ws"), "https": ("https", "wss")}


class TrustedProxyMiddleware:
    def __init__(
        self, app: ASGIApp, trusted_ips: list[str], cloudflare_ranges: list[str] | None = None
    ) -> None:
        self.app = app
        self.trusted = frozenset(trusted_ips)
        self.cloudflare = tuple(
            ipaddress.ip_network(r, strict=False) for r in (cloudflare_ranges or [])
        )

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        if scope["type"] in ("http", "websocket") and self.trusted:
            peer = scope.get("client")
            if peer is not None and peer[0] in self.trusted:
                scope = self._resolve(scope, peer[1], self.cloudflare)
        await self.app(scope, receive, send)

    @staticmethod
    def _resolve(
        scope: Scope,
        peer_port: int,
        cloudflare: tuple[ipaddress.IPv4Network | ipaddress.IPv6Network, ...] = (),
    ) -> Scope:
        headers = dict(scope["headers"])  # the proxy sets each of these once
        scope = dict(scope)
        real_ip = _parse_ip(headers.get(b"x-real-ip"))
        # Absent or malformed: keep the proxy's own address.
        if real_ip is not None:
            client = real_ip
            if any(real_ip in net for net in cloudflare):
                # Absent or malformed: keep the edge address, one bucket per edge.
                client = _parse_ip(headers.get(b"cf-connecting-ip")) or real_ip
            scope["client"] = (str(client), peer_port)
        proto = headers.get(b"x-forwarded-proto", b"").decode("latin1").strip().lower()
        if proto in _SCHEMES:
            http_scheme, ws_scheme = _SCHEMES[proto]
            scope["scheme"] = ws_scheme if scope["type"] == "websocket" else http_scheme
        return scope


def _parse_ip(raw: bytes | None) -> ipaddress.IPv4Address | ipaddress.IPv6Address | None:
    with contextlib.suppress(ValueError):
        return ipaddress.ip_address((raw or b"").decode("latin1").strip())
    return None


def log_client_ip(
    peer: str,
    headers: list[tuple[bytes, bytes]],
    trusted_ips: frozenset[str],
    cloudflare: tuple[ipaddress.IPv4Network | ipaddress.IPv6Network, ...] = (),
) -> str:
    """The address to write in the access log. Never used to rate-limit or to authorise.

    Same trust rule as ``TrustedProxyMiddleware``: no header is read unless the TCP peer is
    one of ``trusted_ips``. From such a peer, in order: ``CF-Connecting-IP`` (only when the
    vouched-for ``X-Real-IP`` is a Cloudflare edge, as above), ``X-Real-IP``, then the last
    ``X-Forwarded-For`` hop that is not itself a trusted proxy. That last fallback is the one
    that can be client-written (Web Station does not set the header), which is why the
    rate limiter never reads it; it only applies when no ``X-Real-IP`` arrived, i.e. a call
    made on the NAS itself. Otherwise the peer.
    """
    if peer not in trusted_ips:
        return _normalise(peer)
    by_name: dict[bytes, list[bytes]] = {}
    for name, value in headers:
        by_name.setdefault(name.lower(), []).append(value)
    real_ip = _parse_ip(by_name.get(b"x-real-ip", [None])[-1])
    if real_ip is not None:
        if any(real_ip in net for net in cloudflare):
            cf = _parse_ip(by_name.get(b"cf-connecting-ip", [None])[-1])
            return _normalise(str(cf or real_ip))
        return _normalise(str(real_ip))
    hops = b",".join(by_name.get(b"x-forwarded-for", [])).decode("latin1").split(",")
    for raw in reversed(hops):
        hop = _parse_ip(raw.encode("latin1"))
        if hop is None:
            break  # garbage: nothing further left can be vouched for
        if str(hop) not in trusted_ips:
            return _normalise(str(hop))
    return _normalise(peer)


def _normalise(host: str) -> str:
    """Canonical text form; an IPv4-mapped IPv6 address is shown as the IPv4 it carries."""
    try:
        addr = ipaddress.ip_address(host)
    except ValueError:
        return "unknown"  # never echo a value that is not an address into a log line
    if isinstance(addr, ipaddress.IPv6Address) and addr.ipv4_mapped is not None:
        return str(addr.ipv4_mapped)
    return str(addr)
