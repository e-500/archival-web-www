# Archival Web

One-page Italian introduction to the Archival Web proposal, served as a static site at [archival-web.chillsharp.dev](https://archival-web.chillsharp.dev/).

## Server deployment

Point `archival-web.chillsharp.dev` to the host running Traefik and ensure the external `traefik-net` Docker network exists. From the checkout on the server, run:

```sh
./deploy.sh
```

The script fast-forwards the checkout to `main`, validates the site, and rebuilds and recreates its Docker Compose service. The server needs access to `origin`, Node.js, and Docker Compose.
