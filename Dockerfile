# syntax=docker/dockerfile:1
FROM caddy:2.11.9-builder AS builder

# golang.org/x/net is pinned to v0.62.0 for CVE-2026-78661 (Caddy 2.11.9 ships 0.60.0).
# Drop the --replace once Caddy itself requires golang.org/x/net >= 0.62.0.
# (--replace, not --with: x/net is no Caddy module, --with would add a blank import.)
RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare@v0.2.4 \
    --replace golang.org/x/net=golang.org/x/net@v0.62.0

FROM caddy:2.11.9

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
