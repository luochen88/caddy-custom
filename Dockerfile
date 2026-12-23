ARG CADDY_TAG=2
FROM caddy:${CADDY_TAG}-builder AS builder

RUN xcaddy build "$CADDY_VERSION" \
    --with github.com/caddy-dns/alidns@latest \
    --with github.com/mholt/caddy-dynamicdns@latest \
    --output /usr/bin/caddy

FROM caddy:${CADDY_TAG}
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
