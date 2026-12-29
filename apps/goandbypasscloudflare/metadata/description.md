# GoAndBypassCloudflare

Drop-in replacement for FlareSolverr. It solves Cloudflare challenges in a pooled Camoufox browser and exposes the FlareSolverr `/v1` API.

## Use with Prowlarr

Settings → Indexer Proxies → FlareSolverr:

- Host: `http://goandbypasscloudflare:8191/`
- No authentication token.

Here it runs with a single browser (`CF_BROWSERS=1`, about 350–500 MB per browser).

Source: https://github.com/athuld/GoAndBypassCloudflare
