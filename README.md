<p align="center">
  <a href="https://statora.timothestoifl24.dev">
    <img src="assets/statora-logo-gradient.svg" alt="Statora" height="72">
  </a>
  <br><br>
  <strong>Self-hosted uptime monitoring and public status pages, from one container.</strong>
  <br><br>
  <a href="https://github.com/timothestoifl24/statora/releases/latest"><img src="https://img.shields.io/github/v/release/timothestoifl24/statora?style=for-the-badge&label=version&color=1f6feb&logo=github&logoColor=white" alt="Latest release"></a>
  <a href="https://hub.docker.com/r/timothestoifl24/statora"><img src="https://img.shields.io/docker/pulls/timothestoifl24/statora?style=for-the-badge&color=12b5a0&logo=docker&logoColor=white" alt="Docker pulls"></a>
  <img src="https://img.shields.io/badge/arch-amd64%20%7C%20arm64-0b1f33?style=for-the-badge" alt="Architectures: amd64 | arm64">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/timothestoifl24/statora?style=for-the-badge&color=0b1f33" alt="License"></a>
  <br><br>
  <a href="https://statora.timothestoifl24.dev/setup/"><strong>Set it up</strong></a> &nbsp;·&nbsp;
  <a href="https://statora.timothestoifl24.dev/guide/">Guide</a> &nbsp;·&nbsp;
  <a href="https://statora.timothestoifl24.dev/screenshots">Screenshots</a> &nbsp;·&nbsp;
  <a href="CHANGELOG.md">Changelog</a> &nbsp;·&nbsp;
  <a href="https://statora.timothestoifl24.dev/dev/">Development docs</a>
</p>

Statora checks your websites, APIs and servers around the clock, groups them into the services your
users depend on, and keeps everyone informed with branded status pages, incident updates and
maintenance notices. It is one container image, plus PostgreSQL and Redis.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/public/screenshots/status-page-dark.webp">
    <img src="docs/public/screenshots/status-page-light.webp" alt="A Statora status page with an active incident, a maintenance notice and 120-day uptime bars" width="820">
  </picture>
</p>

<a href="https://ko-fi.com/Z4F028KJ68"><img src="https://img.shields.io/badge/Buy_me_a_coffee-1f6feb?style=for-the-badge&logo=ko-fi&logoColor=white" alt="Buy me a coffee on Ko-fi"></a>

## <img src=".github/readme/star.svg" alt="" height="20" align="top"> Features

- HTTP(S), TCP, ping, DNS and SQL monitors, with retries and a latency threshold for *degraded*
- Stack and redundancy groups that model how your services depend on each other
- As many public status pages as you like, each with its own accent colour, logo and favicon
- Incidents with Markdown timelines, and maintenance windows that don't count as downtime
- Admin panel based on [Tabler](https://tabler.io), with a dashboard, wallboard and page builder
- Single sign-on with LDAP / Active Directory, OAuth2 / OpenID Connect and SAML 2.0
- REST API (OpenAPI 3.1) with API tokens, ready to import into Bruno

<a id="quick-setup"></a>

## <img src=".github/readme/rocket.svg" alt="" height="20" align="top"> Quick Setup

1. [Install Docker](https://docs.docker.com/get-docker/) with the Compose plugin, or Podman with
   `podman compose`. On Windows, run the commands below in [WSL](https://learn.microsoft.com/windows/wsl/install).
2. Create a folder, get the Compose file, generate the secrets and start the stack:

```bash
mkdir -p statora && cd statora
curl -fsSLO https://raw.githubusercontent.com/timothestoifl24/statora/main/docker-compose.yml
# Generates the secrets once; running this again keeps the existing ones.
grep -qs '^STATORA_SECRET_KEY=' .env || echo "STATORA_SECRET_KEY=$(openssl rand -hex 32)" >> .env
grep -qs '^POSTGRES_PASSWORD=' .env || echo "POSTGRES_PASSWORD=$(openssl rand -hex 32)" >> .env
docker compose up -d
```

3. Open [http://localhost:8000](http://localhost:8000) and create the first administrator.

To update later, run `docker compose pull && docker compose up -d` in the same folder.

This is the bare minimum. See the [documentation](https://statora.timothestoifl24.dev/setup/) for HTTPS,
Kubernetes, backups and the [configuration reference](https://statora.timothestoifl24.dev/reference/configuration).

<a id="development"></a>

## <img src=".github/readme/code.svg" alt="" height="20" align="top"> Development

You need Python 3.13 or newer, [uv](https://docs.astral.sh/uv/), and Docker or Podman.

```bash
# PostgreSQL :5432 and Redis :6379 for development.
docker compose -f docker-compose.dev.yml up -d     # or: podman compose

# Install, migrate with demo data, and run with auto-reload on http://localhost:8000.
uv sync --all-extras
uv run statora init --seed
uv run statora dev

# Tests and lint.
uv run pytest
uv run ruff check src tests && uv run ruff format src tests
```

| Path | What it is |
| --- | --- |
| `src/statora/web/` | The admin panel, the public status pages and the REST API (`/api/v1`) |
| `src/statora/checks/` | The HTTP, TCP, ping, DNS and SQL checks |
| `src/statora/scheduler.py` | Runs every monitor on its interval |
| `src/statora/auth/` | Passwords, API tokens, and LDAP, OIDC and SAML sign-in |
| `src/statora/db/`, `src/statora/migrations/` | The SQLAlchemy models and the Alembic migrations |
| `tests/` | The test suite (pytest) |
| `Dockerfile`, `docker-compose*.yml` | The image, the production stack and the development services |
| `deploy/kubernetes/` | Kubernetes manifests |
| `docs/` | The documentation site (VitePress), published to statora.timothestoifl24.dev |

CI runs lint and the tests on Python 3.13 to 3.15 for every pull request. Python 3.15, the SSO test
services and the rest of the workflow are covered in
[Contributing](https://statora.timothestoifl24.dev/reference/contributing).

## <img src=".github/readme/sitemap.svg" alt="" height="20" align="top"> Architecture

```mermaid
flowchart TB
  visitors(["status page visitors"])
  admins(["admins / API clients"])
  subgraph box["statora — one container, amd64 + arm64"]
    web["FastAPI app<br/>admin panel, status pages, REST API /api/v1"]
    sched["Scheduler<br/>runs the checks on the leader replica"]
  end
  pg[("PostgreSQL<br/>monitors, results, pages")]
  redis[("Redis<br/>cache, monitor state, leader lock, pub/sub")]
  targets(["websites, APIs, servers<br/>HTTP, TCP, ping, DNS, SQL"])
  idp(["LDAP / OIDC / SAML"])
  visitors --> web
  admins --> web
  web --> pg
  web --> redis
  web -->|"sign-in"| idp
  sched --> pg
  sched -->|"leader lock, change notices"| redis
  sched -->|"checks"| targets
```

| Image | Runs |
| --- | --- |
| [`timothestoifl24/statora`](https://hub.docker.com/r/timothestoifl24/statora) (`linux/amd64`, `linux/arm64`) | The web app and the check scheduler, started with `statora serve`, which applies the database migrations first |

You can run several replicas behind a load balancer: every one serves the web app, but only the replica
holding the Redis leader lock runs checks, and another takes over if it goes away. Changes made in the
panel reach the scheduler through Redis pub/sub, with a periodic resync as a safety net.

## <img src=".github/readme/code-pull-request.svg" alt="" height="20" align="top"> Contributing

Pull requests are welcome against the `develop` branch; official releases are made from `main`.
Please read [CONTRIBUTING.md](CONTRIBUTING.md) and the [Code of Conduct](CODE_OF_CONDUCT.md) first.

Documentation for `develop` is available for preview at
[statora.timothestoifl24.dev/dev](https://statora.timothestoifl24.dev/dev/).

## <img src=".github/readme/life-ring.svg" alt="" height="20" align="top"> Getting Support

1. [Found a bug?](https://github.com/timothestoifl24/statora/issues)
2. [Have a question?](https://github.com/timothestoifl24/statora/discussions)
3. [Found a vulnerability?](https://github.com/timothestoifl24/statora/security/advisories/new) See [SECURITY.md](SECURITY.md).

## <img src=".github/readme/scale-balanced.svg" alt="" height="20" align="top"> License

Statora is released under the [MIT License](LICENSE). Third-party components are listed in [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).
