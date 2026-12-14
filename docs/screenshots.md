---
title: Screenshots
outline: false
---

# Screenshots

Every image on this page was captured from a running instance filled with demo data from `statora seed`. Nothing here is a mock-up. Click any image to open it at full size.

## Status page

[![Status page in light mode](/screenshots/status-page-light.webp)](/screenshots/status-page-light.webp)

The public status page: the overall status with the active incident's timeline, scheduled maintenance, and 120-day uptime bars. Components show their icon and link to the app behind them.

[![Status page in dark mode with an expanded redundancy group](/screenshots/status-page-dark.webp)](/screenshots/status-page-dark.webp)

Dark mode, with a redundancy group expanded to show its members.

## Monitoring

[![Admin dashboard](/screenshots/dashboard.webp)](/screenshots/dashboard.webp)

The dashboard: how many monitors are up, problems first, the last 30 checks, 24-hour uptime and latency. Search and filter by type, or press <kbd>/</kbd>.

[![Monitors as tiles](/screenshots/dashboard-tiles.webp)](/screenshots/dashboard-tiles.webp)

The tile view. Failing monitors get bigger tiles with the last error and quick actions; <code>/admin?kiosk=1</code> shows the tiles full screen as a wallboard.

[![Monitor detail page with a latency chart](/screenshots/monitor-detail.webp)](/screenshots/monitor-detail.webp)

Monitor details: 24-hour latency chart, status changes, configuration and the groups it belongs to.

[![Redundancy group with its members](/screenshots/group-detail.webp)](/screenshots/group-detail.webp)

A redundancy group and the live status of each member.

[![Editing a redundancy group with the two-column member picker](/screenshots/group-form.webp)](/screenshots/group-form.webp)

Editing a group in a dialog: stack or redundancy, the number of members that must be up, and a two-column member picker.

[![Choosing a monitor icon](/screenshots/monitor-icon.webp)](/screenshots/monitor-icon.webp)

Giving a monitor an icon: search the bundled Font Awesome icons, upload an image or paste a URL, and add a link to the app behind it.

## Status pages, incidents and maintenance

[![Status pages overview](/screenshots/status-pages.webp)](/screenshots/status-pages.webp)

All status pages with their current status, favicon and size.

[![Status page settings dialog](/screenshots/page-settings.webp)](/screenshots/page-settings.webp)

Status page settings in a dialog: title, address, description, favicon, logo, accent colour and uptime bars.

[![Status page components editor](/screenshots/page-builder.webp)](/screenshots/page-builder.webp)

The components editor: groups, public names, and drag and drop to reorder.

[![Incident with timeline and ITSM ticket](/screenshots/incident.webp)](/screenshots/incident.webp)

An incident with its update timeline and an internal ITSM ticket reference.

[![Maintenance window editor](/screenshots/maintenance.webp)](/screenshots/maintenance.webp)

A maintenance window with its change number, affected monitors and status pages.

## Access and automation

[![OpenID Connect provider configuration](/screenshots/auth-provider.webp)](/screenshots/auth-provider.webp)

Configuring an OpenID Connect provider, including group-to-role mapping.

[![API tokens page](/screenshots/api-tokens.webp)](/screenshots/api-tokens.webp)

Personal API tokens with read/write scopes and optional expiry.

[![Swagger UI for the Statora API](/screenshots/api-docs.webp)](/screenshots/api-docs.webp)

The built-in Swagger UI for the REST API.
