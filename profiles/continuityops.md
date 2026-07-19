# Profile: ContinuityOps-shaped

Full zero-hop graph as proven in ContinuityOps:

- `publish-ok` → independent reviewer dispatch
- reviewer pass + CI → merge to `candidate/portfolio-<7sha>` (not `main`)
- judge `merge_ready: no` → nixer → fixer → provisional judges → fresh judges
- **`main` only after fresh council pass + CI**
- junior exception-only; chief pager for escapes
- keep-warm issue (historically `#4`) smoked at >9h

## Golden reference

Repository: `nathanielecon/ContinuityOps`  
Decisions: D-026, D-031, D-034, D-037, D-042, D-047 (see that repo’s
`OPERATING_STATE.md` / `AGENTS.md`).

This skill’s `kit/` was extracted from that reference. Prefer reading ContinuityOps
only when you need portfolio/evidence specifics beyond the dispatch control plane.

## Extra target-repo expectations

- `evidence/judges/**` paths for council artifacts (or adapt workflow globs)
- Check-run names expected by `junior-actuate` (adjust if your CI differs)
- Mandarin inter-agent free text (optional language profile)
- Sticky issues: keep-warm + `[pager] chief-supervisor`
