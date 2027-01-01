# subdocker-2: nginx as a non-root user, with current Alpine security fixes.
FROM nginxinc/nginx-unprivileged:1.31.7-alpine3.24@sha256:b5047b9b76845eac124358373c6852377c52e4b05834a47647e955dd91cb8f1e

# Upstream rebuilds of this image can lag weeks behind Alpine security fixes,
# so apply them at build time. ./setup.sh --rebuild picks up newer fixes.
USER 0:0
RUN apk upgrade --no-cache

# Same unprivileged user as the base image.
USER 101:101
