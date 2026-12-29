FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/ueffel/caddy-brotli \
    --with github.com/mholt/caddy-ratelimit \
    --with github.com/sablierapp/sablier-caddy-plugin

FROM caddy:latest

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
