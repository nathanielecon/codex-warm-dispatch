# Wire format

Markers keep the `continuityops-*` brand so this kit stays drop-in compatible
with the ContinuityOps golden reference. Treat them as the skill’s v1 protocol
name, not as “this repo must be named ContinuityOps.”

## Patch publish (worker → GHA)

```text
<!-- continuityops-patch-v1 -->
base_branch: main
base_sha: <40_hex>
context_remaining: <pct>

```diff
<full unified diff relative to base_sha>
```
```

Multipart: `<!-- continuityops-patch-v1 part=K/N -->` before extra fences.

## Junior merge intent

```text
<!-- continuityops-merge-v1 -->
pr: <n>
d037_issue: <n>
```

## Junior dispatch intent

```text
<!-- continuityops-dispatch-v1 -->
target_issue: <n>
```

Plus a fenced body containing `@codex`.

## Chief page

```text
<!-- continuityops-chief-page-v1 -->
reason: <one line>
issue_ids: [..]
recommended_action: replace_junior|ask_owner|observe|intervene_pipeline
context_remaining: <pct_or_unknown>
```

## Labels

| Label | Meaning |
| --- | --- |
| `codex-dispatch` | Queue membership (required) |
| `dispatching` / `dispatched` / `dispatch-failed` | Fallback control-center lifecycle |
| `zh-dispatching` / `zh-dispatched` | Zero-hop idempotency |
| `chief-pager` | Open chief pages |
| `junior-exception` | Junior exception wake issues |
| `fail-class:<hash>` | Dynamic same-class strike tracking |

## Keep-warm stamp

Authoritative for App path: latest Codex task / connector activity timestamp on
the keep-warm issue (`KEEPWARM_ISSUE` in `pipeline-zero-hop.yml`).
Smoke when age > ~9h; never dispatch real work into a cold Environment.
