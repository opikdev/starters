# Starters

Agent-ready starter templates you can clone, run, and customize with coding agents. This parent repo holds the catalog, the shared baseline, and the tooling that keeps every starter consistent.

[![CI](https://github.com/opikdev/starters/actions/workflows/ci.yml/badge.svg)](https://github.com/opikdev/starters/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

## Starters

Each is a separate repo with its own CI and releases. Create a project from a starter with `pik new <name>`, or clone any repo directly.

<!-- starters:start -->
| Name | Type | Version | What you get |
|---|---|---|---|
| [agent-harness](https://github.com/opikdev/agent-harness) | addon | v0.3.0 | Project map, agent skills, and enforced checks for any repo |
| [fullstack-nextjs-starter](https://github.com/opikdev/fullstack-nextjs-starter) | starter | v0.1.2 | Next.js app with accounts, Drizzle, Postgres, email, and shadcn/ui |
| [saas-nextjs-starter](https://github.com/opikdev/saas-nextjs-starter) | starter | v0.1.0 | SaaS app in Next.js with accounts, teams, and Stripe subscriptions |
| [mobile-expo-starter](https://github.com/opikdev/mobile-expo-starter) | starter | v0.1.0 | iOS and Android app in Expo with accounts and a sample API |
| [site-astro-starter](https://github.com/opikdev/site-astro-starter) | starter | v0.1.0 | Website with a blog in Astro, with Markdown, SEO, and no JavaScript by default |
| [monorepo-react-hono-starter](https://github.com/opikdev/monorepo-react-hono-starter) | starter | v0.1.1 | React web app and Hono API in one repo, with shared types, Postgres, and auth |
| [api-hono-starter](https://github.com/opikdev/api-hono-starter) | starter | v0.6.1 | TypeScript API with Hono, Drizzle, Postgres, OpenAPI, and auth |
| [mcp-server-ts-starter](https://github.com/opikdev/mcp-server-ts-starter) | starter | v0.4.2 | MCP server in TypeScript with stdio, HTTP, OAuth, and tool tests |
| [api-go-starter](https://github.com/opikdev/api-go-starter) | starter | v0.4.1 | Go API with net/http, contract-first OpenAPI, sqlc, Postgres, and auth |
| [mcp-server-python-starter](https://github.com/opikdev/mcp-server-python-starter) | starter | v0.3.2 | MCP server in Python with stdio, HTTP, OAuth, and tool tests |
| [api-fastapi-starter](https://github.com/opikdev/api-fastapi-starter) | starter | v0.4.2 | Python API with FastAPI, SQLAlchemy, Postgres, background jobs, and auth |
| [ai-agent-mastra-starter](https://github.com/opikdev/ai-agent-mastra-starter) | starter | v0.3.0 | AI agent API with Mastra, Claude, tool approvals, guardrails, and evals |
| [spa-react-starter](https://github.com/opikdev/spa-react-starter) | starter | v0.1.1 | React SPA with Vite, TanStack Router and Query, shadcn/ui, and cookie sessions |
<!-- starters:end -->

Add-ons go into an existing repo with `pik add <name>`, such as `pik add agent-harness`. `pik list` always shows the latest catalog, and `pik list --json` gives agents and scripts the same list as JSON.

## Features

- **Template catalog:** `catalog.yaml` lists every starter, its repo, and its released version.
- **Shared baseline:** `base/` holds the license, community files, and workflows that every starter shares.
- **Enforced standards:** CI fails when a starter edits a baseline file by hand, or drops a required file or README section.
- **Sync by pull request:** a change to `base/` opens a PR in each starter, so you can review it there.
- **`pik` CLI:** `pik new` creates a project from a pinned starter release. It lives in [opikdev/pik](https://github.com/opikdev/pik).
- **Every starter is proven:** CI generates each released starter with `pik` and runs its checks.

## Quick start

To create a project from a starter, install `pik`:

```sh
brew install opikdev/tap/pik
pik new api-hono-starter my-api
```

Or run it without installing, with `npm create pik@latest`. The [pik README](https://github.com/opikdev/pik#quick-start) lists every install method.

To work on the starters themselves, you need Git, Bash, and [`yq`](https://github.com/mikefarah/yq) v4.

```sh
git clone https://github.com/opikdev/starters
cd starters
scripts/clone-starters.sh
```

Each starter is checked out inside this folder and ignored by this repo. The script skips any that are already there.

## Usage

Run the same checks as CI. They also need `actionlint` and `shellcheck`:

```sh
scripts/check.sh
```

Other common tasks:

- To add a starter, follow [Add a starter](docs/add-a-starter.md). The [catalog format](docs/catalog.md) lists every field.
- To change a shared file, follow [Change the baseline](docs/baseline.md).
- To see what every repo must include, read the [repo standards](docs/repo-standards.md).
- To understand how the pieces fit, read the [architecture](docs/architecture.md) and [decisions](docs/decisions/).
- To change or release `pik`, work in [opikdev/pik](https://github.com/opikdev/pik).

## Project structure

| Path | Purpose |
|---|---|
| `catalog.yaml` | Every starter, its repo, and its released version |
| `base/` | Files synced into every starter |
| `renovate/` | Renovate preset that starters extend |
| `scripts/` | Clone, sync, and check scripts, with their tests |
| `install.sh` | Forwards the old install URL to the script in opikdev/pik |
| `docs/` | Architecture, reference pages, and decisions |

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request, and follow the [code of conduct](CODE_OF_CONDUCT.md).

## Security

Report vulnerabilities privately, as described in [SECURITY.md](SECURITY.md).

## License

Released under the [MIT License](LICENSE).
