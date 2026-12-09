"""In-memory per-IP rate limiter for the unauthenticated endpoints.

The DB-backed ``rate_limits`` table is keyed by ``device_id`` (FK to devices), so it
cannot track anonymous callers. ``/comments/mvp`` and ``/comments/zapzap-analysis`` call
paid LLM APIs, so we cap calls per client IP to bound cost-abuse once public.

Callers pass a ``bucket`` so that unrelated endpoints do not share a counter: spamming
``POST /groups`` must not consume the quota that protects the paid LLM calls. Each
bucket carries its own thresholds.

State is process-local: the production deploy runs a single uvicorn worker
(see docker-compose.prod.yml) so the window is authoritative.

The client address is ``request.client.host`` and nothing else. Behind Synology Web
Station, ``TrustedProxyMiddleware`` (``app/services/trusted_proxy.py``) has already set it
from the proxy's ``X-Real-IP``; ``X-Forwarded-For`` is never read, because Web Station
passes it through exactly as the client wrote it.

An IPv6 client is keyed on its /64: one subscriber holds a whole /64 and can pick any address
in it per request, so a /128 key would give each request a fresh bucket. Cloudflare serves
IPv6 to visitors even when the origin has none, which makes this reachable in production.
"""

from __future__ import annotations

import ipaddress
import time
from dataclasses import dataclass

from fastapi import Request

from app.config import get_settings
from app.services.rate_limiter import RateLimitDecision


@dataclass(slots=True)
class _Window:
    minute_start: float
    minute_count: int
    hour_start: float
    hour_count: int


# Keyed by (bucket, ip) — see the module docstring on why the bucket is part of it.
_buckets: dict[tuple[str, str], _Window] = {}
_last_sweep = 0.0


def client_ip(request: Request) -> str:
    """Client IP as the trusted-proxy middleware resolved it — see the module docstring."""
    if not request.client:
        return "unknown"
    host = request.client.host
    try:
        addr = ipaddress.ip_address(host)
    except ValueError:
        return host
    if isinstance(addr, ipaddress.IPv6Address):
        if addr.ipv4_mapped is not None:
            return str(addr.ipv4_mapped)
        return str(ipaddress.ip_network(f"{addr}/64", strict=False))
    return str(addr)


def reset() -> None:
    """Clear all buckets — used by tests."""
    _buckets.clear()
    global _last_sweep
    _last_sweep = 0.0


def _sweep(now: float) -> None:
    """Evict IPs whose hour window has fully elapsed, to bound memory."""
    global _last_sweep
    if now - _last_sweep < 3600:
        return
    _last_sweep = now
    stale = [key for key, w in _buckets.items() if now - w.hour_start >= 3600]
    for key in stale:
        del _buckets[key]


def is_exhausted(ip: str, *, bucket: str, per_minute: int, per_hour: int) -> bool:
    """Whether ``(bucket, ip)`` is already over a threshold, without counting a call.

    For buckets that count failures rather than attempts: the caller checks before doing
    the expensive work and only calls ``check_ip_rate_limit`` once the attempt has failed.
    """
    now = time.monotonic()
    w = _buckets.get((bucket, ip))
    if w is None:
        return False
    if now - w.minute_start < 60 and w.minute_count >= per_minute:
        return True
    return now - w.hour_start < 3600 and w.hour_count >= per_hour


def check_ip_rate_limit(
    ip: str,
    *,
    bucket: str = "llm",
    per_minute: int | None = None,
    per_hour: int | None = None,
) -> RateLimitDecision:
    """Count one call against ``(bucket, ip)`` and say whether it may proceed.

    ``per_minute``/``per_hour`` default to the LLM thresholds, so the original call
    sites keep their behaviour unchanged.
    """
    settings = get_settings()
    if per_minute is None:
        per_minute = settings.ip_rl_per_minute
    if per_hour is None:
        per_hour = settings.ip_rl_per_hour
    now = time.monotonic()
    _sweep(now)

    key = (bucket, ip)
    w = _buckets.get(key)
    if w is None:
        w = _Window(minute_start=now, minute_count=0, hour_start=now, hour_count=0)
        _buckets[key] = w

    if now - w.minute_start >= 60:
        w.minute_start = now
        w.minute_count = 0
    if now - w.hour_start >= 3600:
        w.hour_start = now
        w.hour_count = 0

    if w.minute_count >= per_minute:
        return RateLimitDecision(False, max(1, 60 - int(now - w.minute_start)), "minute")
    if w.hour_count >= per_hour:
        return RateLimitDecision(False, max(1, 3600 - int(now - w.hour_start)), "hour")

    w.minute_count += 1
    w.hour_count += 1
    return RateLimitDecision(allowed=True)
