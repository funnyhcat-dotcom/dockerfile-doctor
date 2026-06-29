# dockerfile-doctor

A zero-dependency CLI that audits Dockerfiles for safer, smaller, production-ready containers: pinned bases, non-root users, secrets, cache hygiene, healthchecks, and build reliability.

```bash
npx dockerfile-doctor Dockerfile --profile strict
npx dockerfile-doctor Dockerfile --format markdown
```

## Why people use it

Dockerfiles often start as quick local scripts and quietly become production infrastructure. Small mistakes can make images huge, flaky, or risky: `latest` base images, root users, baked secrets, `curl | bash`, missing healthchecks, unclean package caches, or copying `.env` into the image. This tool gives maintainers a practical review gate before release.

## Checks

- `FROM` exists and avoids `latest`.
- Strict mode recommends digest-pinned base images.
- Final image uses a non-root `USER`.
- `WORKDIR` is present.
- Long-running services include `HEALTHCHECK`.
- Secret-looking `ARG` / `ENV` values are rejected.
- Remote `ADD` and unnecessary `ADD` are flagged.
- `curl | bash` and `wget | sh` are rejected.
- `apt-get install` uses `--no-install-recommends` and cleans apt lists.
- `apk add` uses `--no-cache`.
- `pip install` uses `--no-cache-dir`.
- `npm install` is nudged toward `npm ci`.
- `chmod 777` is rejected.
- `COPY .env` is rejected.
- `LABEL` metadata is recommended.
- Many `RUN` layers and single-stage build opportunities are highlighted.

## CLI

```text
dockerfile-doctor <Dockerfile> [options]
  --profile <basic|strict>
  --format <text|json|markdown>
  --fail-on-error
  --fail-on-warning
```

## CI example

```yaml
- run: npx dockerfile-doctor Dockerfile --profile strict --fail-on-warning
```

## Good fit for

- SaaS services
- CLI containers
- starter templates
- deployment repos
- open-source projects that publish images
