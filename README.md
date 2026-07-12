# Reliability Control Center

Reliability Control Center is a local web app that turns service telemetry into SLO status, error-budget health, burn-rate alerts, reliability risk, and prioritized engineering actions.

## The Problem

Teams often have plenty of charts but still struggle to answer basic reliability questions:

- Are customers meeting the journeys we promised?
- Which services are burning error budget fastest?
- Did a deployment correlate with a regression?
- Is the data complete enough to trust?
- What should engineers fix first?

This project is a reliability decision layer above observability tools. It is not a replacement for Grafana, Datadog, Prometheus, or OpenTelemetry.

## What It Shows

- Event-based availability, latency, and freshness SLIs
- Explicit SLO definitions and transparent formulas
- Error-budget consumption and projected exhaustion
- Multi-window burn-rate alerts
- Incident contribution estimates
- Deployment correlation without causal blame
- Dependency-aware reliability context
- Data-quality warnings that prevent false confidence
- Explainable reliability risk scores
- Markdown and JSON scorecard exports

## Architecture

```mermaid
flowchart LR
  Browser --> React[React frontend]
  React --> API[FastAPI backend]
  API --> SLO[SLO evaluation engine]
  API --> Burn[Burn-rate policy engine]
  API --> Quality[Data-quality engine]
  API --> Risk[Reliability risk engine]
  API --> SQLite[SQLite scaffold]
  Files[File and mock adapters] --> API
  API --> Export[Markdown and JSON export]
```

## Key Workflow

```mermaid
flowchart LR
  Ingest[Telemetry ingestion] --> Validate[Validation]
  Validate --> SLI[SLI calculation]
  SLI --> SLO[SLO evaluation]
  SLO --> Budget[Error-budget calculation]
  Budget --> Burn[Burn-rate evaluation]
  Burn --> Policy[Policy state]
  Policy --> UI[Dashboard and recommendations]
```

```mermaid
flowchart LR
  Incident[Incident window] --> Services[Affected services]
  Services --> SLOs[Affected SLOs]
  SLOs --> Budget[Budget consumption]
  Budget --> Dependencies[Dependency impact]
  Dependencies --> Priority[Reliability prioritization]
```

## Demo

The bundled e-commerce demo includes:

- Checkout degradation caused by payment dependency instability
- Checkout latency regression after a deployment and rollback
- Reporting telemetry that appears perfect until missing and invalid samples are checked

## Quick Start

```bash
corepack enable
make setup
make backend
```

In another terminal:

```bash
make frontend
```

Open `http://localhost:5173`.

Docker is also available:

```bash
docker compose up --build
```

## Core Calculations

```text
allowed_bad_fraction = 1 - objective
allowed_bad_events = total_events * allowed_bad_fraction
actual_bad_fraction = bad_events / total_events
burn_rate = actual_bad_fraction / allowed_bad_fraction
budget_consumed_ratio = bad_events / allowed_bad_events
budget_remaining_ratio = 1 - budget_consumed_ratio
```

Zero-traffic windows are insufficient data. Missing or invalid telemetry lowers confidence instead of creating a healthy result.

## Repository Structure

```text
backend/      FastAPI app, domain model, calculation engines, tests
frontend/     React and TypeScript dashboard
sample-data/  Demo imports and scenarios
docs/         Architecture, methodology, threat model, extension guide
scripts/      Utility scripts
```

## Testing

```bash
make test
make lint
make typecheck
```

The backend tests cover SLO math, latency SLIs, burn rates, policy state, data quality, incident contribution, deployment correlation, risk scoring, and dependency traversal.

## Screenshots

![Portfolio overview](docs/screenshots/overview.png)
![Service detail](docs/screenshots/services.png)
![SLO detail](docs/screenshots/slos.png)
![Error-budget view](docs/screenshots/budgets.png)
![Dependency view](docs/screenshots/dependencies.png)

Run this after both servers are running:

```bash
make screenshots
```

Generated screenshots are written to `docs/screenshots/`.

## Limitations

- Version 1 is a local demonstration.
- Authentication and multi-tenancy are not implemented.
- SQLite and Alembic are scaffolded, but the demo runs from deterministic seed data.
- Production integrations are adapter interfaces only.
- Risk scoring is a transparent heuristic, not machine learning.

## Roadmap

- Persist services, SLOs, telemetry, incidents, and deployments in SQLite
- Add authenticated users and role-based access
- Implement Prometheus and OpenTelemetry adapters
- Add richer trend history and export customization
- Promote confirmed deployment causes as explicit human decisions

## License

MIT
