# caddy-docker-proxy-cloudflare

Caddy Docker Proxy with the Cloudflare DNS-01 solver compiled in. The upstream
`lucaslorentz/caddy-docker-proxy` images contain only the docker-proxy module,
so `acme_dns cloudflare` fails as unknown issuer there; this image adds
`github.com/caddy-dns/cloudflare` and nothing else.

- Base: `caddy:2.11.9` (pinned; bump in Dockerfile)
- Plugins: `caddy-docker-proxy/v2`, `caddy-dns/cloudflare` (float, rebuilt weekly by CI)
- `CMD ["docker-proxy"]` — config generated from container labels

Verify modules after pulling:

    docker run --rm --entrypoint /bin/caddy \
      ghcr.io/dnyceboy/caddy-docker-proxy-cloudflare:latest version

Public package: pull anonymously. Pin by digest in production compose.
