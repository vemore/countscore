"""One parsable access-log line per request, on stdout, with the real client address.

uvicorn's own access log is off (``uvicorn.access`` at WARNING in ``app/main.py``) and could
not name the client anyway: behind Web Station every peer is the Docker gateway, and uvicorn
does not know ``CF-Connecting-IP``. This middleware is the outermost one, so it sees the raw
TCP peer and resolves the address with ``log_client_ip`` (``app/services/trusted_proxy.py``);
it changes nothing the rate limiters or routes see.

Line format, logfmt, fields always in this order and none ever quoted::

    ts=2026-12-20T09:30:00.123Z ip=203.0.113.9 method=GET path=/health status=200 duration_ms=1.2

What is deliberately **not** in it: the query string (the WebSocket ticket travels there), any
header (``Authorization`` carries the device token), any body (``share_token`` is in bodies).
The path is percent-encoded so a crafted URL cannot add a space or a line break and forge a
second field or line. A WebSocket is one line, written when it ends: method ``WS``, status
101 when accepted, 403 when refused at the handshake.
"""

from __future__ import annotations

import ipaddress
import logging
import sys
import time
from datetime import UTC, datetime
from urllib.parse import quote

from starlette.types import ASGIApp, Message, Receive, Scope, Send

from app.services.trusted_proxy import log_client_ip

LOGGER_NAME = "countscore.access"
_MAX_PATH = 512
_METHOD_OK = frozenset("ABCDEFGHIJKLMNOPQRSTUVWXYZ")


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
        ip = log_client_ip(
            peer[0] if peer else "",
            scope.get("headers", []),
            self.trusted,
            self.cloudflare,
        )
        method = "WS" if scope["type"] == "websocket" else str(scope.get("method", ""))
        if not method or not set(method) <= _METHOD_OK or len(method) > 16:
            method = "-"
        path = quote(str(scope.get("path", "")), safe="/")[:_MAX_PATH] or "/"
        ts = datetime.now(UTC).isoformat(timespec="milliseconds").replace("+00:00", "Z")
        logging.getLogger(LOGGER_NAME).info(
            "ts=%s ip=%s method=%s path=%s status=%d duration_ms=%.1f",
            ts,
            ip,
            method,
            path,
            status_code,
            duration_ms,
        )
