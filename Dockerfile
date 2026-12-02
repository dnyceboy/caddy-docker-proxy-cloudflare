# Caddy + caddy-docker-proxy + Cloudflare DNS-01 solver.
# Upstream lucaslorentz images ship no DNS plugins; this build adds exactly one.
# Base pinned for reproducibility — bump deliberately; weekly CI keeps the
# two plugins current against upstream releases.
ARG CADDY_VERSION=2.11.9

FROM caddy:${CADDY_VERSION}-builder AS builder

# caddy-docker-proxy ref: release tag (default) or branch/sha for experiments
ARG CDP_REF=v2.13.1

RUN xcaddy build \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2@${CDP_REF} \
    --with github.com/caddy-dns/cloudflare

FROM caddy:${CADDY_VERSION}-alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

ENTRYPOINT ["/usr/bin/caddy"]
# docker-proxy: config is generated from container labels
CMD ["docker-proxy"]
