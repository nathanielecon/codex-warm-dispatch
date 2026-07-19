# Codex Warm Dispatch

**Chief entrypoint:** [`CHIEF_INSTALL.md`](./CHIEF_INSTALL.md)

Portable skill for running **warm Codex Cloud workers** with:

- App-path `@codex` dispatch (receive-only sandboxes)
- Patch-in-comment mechanical publish (`codex-patch-publish`)
- Junior actuation via GHA intents (`junior-actuate`)
- Evented zero-hop pipeline + keep-warm smoke (`pipeline-zero-hop`)
- Durable chief / junior pager markers

This repository is a **chief-facing install kit**, not a shared warm cache.
Warmth is always per Codex Cloud Environment / target repo.

## Golden reference

Proven end-to-end in [`nathanielecon/ContinuityOps`](https://github.com/nathanielecon/ContinuityOps).
Wire markers keep the `continuityops-*` names so drop-in assets stay compatible
with that reference.

## Layout

| Path | Purpose |
| --- | --- |
| [`CHIEF_INSTALL.md`](./CHIEF_INSTALL.md) | Ordered install a cold chief can execute |
| [`docs/CONSTITUTION.md`](./docs/CONSTITUTION.md) | Non-negotiable decisions |
| [`docs/ROLES.md`](./docs/ROLES.md) | Chief / junior / worker / GHA ownership |
| [`docs/WIRE_FORMAT.md`](./docs/WIRE_FORMAT.md) | HTML markers and labels |
| [`kit/`](./kit/) | Copy into the **target** repository root |
| [`profiles/`](./profiles/) | Minimal vs ContinuityOps-shaped adoption |

## License

MIT — see [`LICENSE`](./LICENSE).
