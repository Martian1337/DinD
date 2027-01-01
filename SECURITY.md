# Security policy

## Reporting a vulnerability

Please report security problems privately through GitHub: open the
repository's **Security** tab and choose **Report a vulnerability**. Do not
open a public issue.

Include what you found, how to reproduce it, and which commit you tested.

## Supported versions

Only the latest commit on `main` is supported. Fixes are not backported.

## How dependencies are kept patched

All images and GitHub Actions are pinned to exact versions. Dependabot
proposes updates, CI tests them, and a daily Trivy scan checks every image for
fixable HIGH and CRITICAL vulnerabilities. See
[Updates and security fixes](README.md#updates-and-security-fixes) for the
details.

## Scope

The `dind` container runs with Docker's `--privileged` mode by design. Anyone
who can run commands inside it can control the host. Reports that depend only
on that are out of scope. See the [Security](README.md#security) section of
the README.
