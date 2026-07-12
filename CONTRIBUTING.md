# Contributing

Thanks for taking a look at Reliability Control Center.

Good contributions keep reliability concepts explicit and testable:

- Keep calculations outside route handlers.
- Prefer user-facing SLIs over infrastructure symptoms.
- Add tests for any formula or policy change.
- Show uncertainty when telemetry is incomplete.
- Do not label correlation as causation without a user-confirmed decision.

## Local Development

```bash
make setup
make backend
make frontend
```

Run checks before opening a pull request:

```bash
make test
make lint
make typecheck
```

## Adding an SLI Type

Document the user outcome, good-event criteria, total-event criteria, exclusions, and data-quality expectations. Add unit tests for zero traffic and malformed telemetry.

## Adding an Adapter

Use `backend/app/adapters/interfaces.py` and keep provider details out of calculation engines.

