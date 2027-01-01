# subdocker-2

nginx running inside the Docker-in-Docker daemon. The config and content in
this directory are mounted read-only into the container.

## Image

Built from the local `Dockerfile`, which starts from
[`nginxinc/nginx-unprivileged`](https://hub.docker.com/r/nginxinc/nginx-unprivileged)
(the official nginx build, running as the non-root user uid 101 on port 8080),
pinned by tag and digest. The only change is `apk upgrade`, which installs
Alpine security fixes released since that image was published. Run
`./setup.sh --rebuild` to pick up newer ones.

## Files

- `Dockerfile`: the base image plus the security fix step.
- `.dockerignore`: keeps everything else out of the build, since nothing is
  copied into the image.

- `nginx/default.conf`: server config. Serves `html/`, answers `/healthz` for
  the health check, allows only `GET` and `HEAD`, refuses dotfiles, and hides
  the nginx version.
- `html/index.html`: the page served at `/`.

Changes under `html/` show up on the next page load. After editing
`default.conf`, restart the service:

```bash
docker compose exec dind docker compose -f /workspace/stack/compose.yaml restart subdocker-2
```

## Access

Traefik sends every request on the published port to subdocker-2
(<http://127.0.0.1:8080/> by default) and adds the security headers.

subdocker-2 is only on the internal `web-backend` network: no published port,
no internet access, and nothing reachable except Traefik.

```bash
./exec.sh subdocker-2 nginx -T   # print the effective config
```
