# Profile: minimal-core

Use when you want warm workers + App dispatch + mechanical publish, without a
full judge council.

## Enable

1. Follow [`CHIEF_INSTALL.md`](../CHIEF_INSTALL.md) steps 1–8.
2. Keep `codex-patch-publish` + `junior-actuate`.
3. In `pipeline-zero-hop.yml`, either:
   - keep keep-warm / publish-ok → reviewer dispatch hops only, or
   - disable council-specific jobs (judge paths, provisional/fresh) until needed.
4. Merge policy: chief or junior may merge to `main` after CI + reviewer pass
   (no candidate/fresh-council requirement).

## Skip / defer

- Portfolio tip-binding evidence
- Three-judge provisional/fresh loops
- Heavy `.codex` infra toolchain (slim setup script)

## Still required

- Zero secrets in Environment
- Patch marker completion (C-04)
- Keep-warm before real dispatch
- Receive-only workers
