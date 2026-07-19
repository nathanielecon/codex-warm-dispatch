# Constitution — portable decisions

These are the non-negotiable rules of the skill. ContinuityOps decision IDs
(D-026 … D-047) are cited as provenance; a new repo may rename them locally
but must not weaken the red lines.

## C-01 — One Environment per target repo (D-026)

- Codex Cloud Environment: cache **On**
- Only paste in-repo `.codex/cloud-setup.sh` and `.codex/cloud-maintenance.sh`
- **Zero credentials / env vars** in the Environment
- Warmth is a toolchain cache (~12h), not auth material
- Warmth does not carry across repos or Environments

## C-02 — Workers are receive-only (D-027 / D-031 / D-034)

- Dispatch via `@codex` on supervisor/owner-authored `codex-dispatch` issues
- Sandbox must not rely on `git push` / `gh` (often missing or 403)
- Completion requires mechanical patch publish, not `make_pr` prose
- `codex login` inside any cloud worker container is prohibited

## C-03 — Worker gets data, not permission (D-028)

- Cross-repo material is packaged into the prompt or a read-only vendored snapshot
- Do not widen worker clone grants to “solve” multi-repo access
- Control-center / chief supplies context per task

## C-04 — Publish is GHA + ephemeral token (D-034)

- Wire marker: `<!-- continuityops-patch-v1 -->` + `base_branch` + `base_sha` + fenced unified diff
- `codex-patch-publish` applies at declared `base_sha`, pushes `codex/issue-<n>-<7sha>`, opens PR
- Settings must allow Actions write + create PRs
- Platform Create PR / control-center apply are fallbacks only

## C-05 — Independent review before trust (D-037 pattern)

- After `publish-ok`, an **independent** reviewer round runs declared checks
- Merge signal = CI green + structured `verdict: pass`
- Repair findings go to a fixer round, not the reviewer rewriting itself

## C-06 — Junior judgment, GHA actuation (D-042)

- Junior may emit `<!-- continuityops-merge-v1 -->` / `<!-- continuityops-dispatch-v1 -->`
- `junior-actuate` performs merge/dispatch with `GITHUB_TOKEN`
- No secrets injected into Codex Environment for junior competence

## C-07 — Zero-hop owns routine hops (D-047)

- `pipeline-zero-hop` owns mechanical phase transitions and keep-warm smoke
- Junior is **exception-only** (scope fights, fuzzy stop/escalate, two-strike, cross-lane locks)
- Intermediate landings → candidate branch; **`main` only after the profile’s fresh gate**
- Durable pager: `chief-pager` + `<!-- continuityops-chief-page-v1 -->`

## C-08 — PAT / App scopes on actuation seats

Expand GitHub permissions on chief, junior seat tokens, and Actions — never on
the worker Environment. Prefer least privilege that still allows issues, PRs,
contents, and (optionally) admin if visibility changes are in scope.

## C-09 — Language profile (optional)

ContinuityOps uses Simplified Chinese for inter-agent free text and English for
recruiter-facing artifacts. Other adopters may set a language profile; marker
field names stay English for machine parsing.
