# Roles

## Owner (human)

Constitutional gates only: credentials/secrets, spend ceilings,
destructive/irreversible ops, external publication, H0-style approvals.
Creates the Codex Environment once. Expands PAT/App scopes for actuation seats.

## Chief supervisor

- Stream-boundary verdicts (not per-PR micromanagement)
- Durable pager drain: `gh issue list --label chief-pager --state open` on every wake
- Escapes zero-hop cannot decide; replace junior when stuck / low context
- Does **not** own routine hops (GHA does)

## Junior supervisor

- Exception-only judgment under the zero-hop profile
- Emits D-042 intent markers when merge/dispatch is required
- Never uses App sandbox as `gh`; never treats `make_pr` as done
- On missing wake-packet fields: `failed` + page chief — no hop guessing

## Codex implementation worker

- One atomic task, explicit write scope, declared validation
- Ends with patch marker + full unified diff
- Holds zero repo credentials

## Independent reviewer (D-037 pattern)

- Read-only relative to the worker’s transcript
- Applies PR at declared `base_sha`, runs declared commands, emits `verdict`

## GitHub Actions

- `codex-patch-publish` — publish surface
- `junior-actuate` — merge/dispatch intents
- `pipeline-zero-hop` — mechanical hops + keep-warm check
- `codex-keepwarm` — experimental only; do not trust bot `@codex` without proof

## Monitor (optional)

Significant-only bottleneck reports to chief — never a silent authority expansion.
