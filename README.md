<p align="center">
  <img src="assets/statora-logo-gradient.svg" alt="Statora" height="72">
  <br><br>
  <strong>Self-hosted uptime monitoring and public status pages, from one container.</strong>
  <br><br>
  <a href="https://github.com/timothestoifl24/statora/releases/latest"><img src="https://img.shields.io/github/v/release/timothestoifl24/statora?style=for-the-badge&label=version&color=1f6feb&logo=github&logoColor=white" alt="Latest release"></a>
  <a href="https://hub.docker.com/r/timothestoifl24/statora"><img src="https://img.shields.io/docker/pulls/timothestoifl24/statora?style=for-the-badge&color=12b5a0&logo=docker&logoColor=white" alt="Docker pulls"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/timothestoifl24/statora?style=for-the-badge&color=0b1f33" alt="License"></a>
  <a href="https://github.com/timothestoifl24/statora/actions/workflows/pages.yml"><img src="https://img.shields.io/github/actions/workflow/status/timothestoifl24/statora/pages.yml?branch=main&style=for-the-badge&label=docs&color=0b1f33&logo=readthedocs&logoColor=white" alt="Docs build"></a>
  <br><br>
  <a href="https://statora.timothestoifl24.dev/setup/"><strong>Set it up</strong></a> &nbsp;·&nbsp;
  <a href="https://statora.timothestoifl24.dev/guide/">Guide</a> &nbsp;·&nbsp;
  <a href="https://statora.timothestoifl24.dev/screenshots">Screenshots</a> &nbsp;·&nbsp;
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

## <img src=".github/readme/star.svg" height="22"> Features

- HTTP(S), TCP, ping, DNS and SQL monitors, with retries and a latency threshold for *degraded*
- Stack and redundancy groups that model how your services depend on each other
- As many public status pages as you like, each with its own accent colour, logo and favicon
- Incidents with Markdown timelines, and maintenance windows that don't count as downtime
- Admin panel based on [Tabler](https://tabler.io), with a dashboard, wallboard and page builder
- Single sign-on with LDAP / Active Directory, OAuth2 / OpenID Connect and SAML 2.0
- REST API (OpenAPI 3.1) with API tokens, ready to import into Bruno

## <img src=".github/readme/rocket.svg" height="22"> Quick Setup

1. [Install Docker](https://docs.docker.com/get-docker/)
2. Download the Compose file and the example settings:

```bash
curl -fsSLO https://raw.githubusercontent.com/timothestoifl24/statora/main/docker-compose.yml
curl -fsSL https://raw.githubusercontent.com/timothestoifl24/statora/main/.env.example -o .env
```

3. Set `STATORA_SECRET_KEY`, `POSTGRES_PASSWORD` and `STATORA_BASE_URL` in `.env`
4. Bring up your stack by running

```bash
docker compose up -d
```

5. Open [http://localhost:8000](http://localhost:8000) and create the admin account

This is the bare minimum. See the [documentation](https://statora.timothestoifl24.dev/setup/) for HTTPS,
Kubernetes, backups and the [configuration reference](https://statora.timothestoifl24.dev/reference/configuration).

## <img src=".github/readme/handshake.svg" height="22"> Contributing

Pull requests are welcome against the `develop` branch; official releases are made from `main`.
Please read [CONTRIBUTING.md](CONTRIBUTING.md) and the [Code of Conduct](CODE_OF_CONDUCT.md) first.
How to run Statora locally is described under [development](https://statora.timothestoifl24.dev/reference/development).

Documentation for `develop` is available for preview at
[statora.timothestoifl24.dev/dev](https://statora.timothestoifl24.dev/dev/).

## <img src=".github/readme/life-ring.svg" height="22"> Getting Support

1. [Found a bug?](https://github.com/timothestoifl24/statora/issues)
2. [Found a vulnerability?](https://github.com/timothestoifl24/statora/security/advisories/new) See [SECURITY.md](SECURITY.md).

## <img src=".github/readme/scale-balanced.svg" height="22"> License

Statora is released under the [MIT License](LICENSE). Third-party components are listed in [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).
