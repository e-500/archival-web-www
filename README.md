# Archival Web

One-page Italian introduction to the Archival Web proposal, served as a static site at [archival-web.chillsharp.dev](https://archival-web.chillsharp.dev/).

## Publish with Docker

Point `archival-web.chillsharp.dev` to the host running Traefik, ensure the external `traefik-net` Docker network exists, then run:

```sh
node scripts/verify-static-site.mjs
docker compose -f docker/docker-compose.yml up -d --build
```

The Compose service attaches to `traefik-net` and publishes HTTPS traffic through the `websecure` entrypoint using the `letsencrypt` certificate resolver.
