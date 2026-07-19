# Chief install — Codex Warm Dispatch

Give a chief **this file’s URL**. A cold seat should be able to implement the
warm-worker + zero-hop framework without reading ContinuityOps archaeology.

## What you are installing

A GitHub-native control plane:

```text
chief / junior (judgment)
        │
        │  @codex on labeled queue issues
        ▼
Codex App worker (receive-only; emits patch marker)
        │
        ▼
GHA: codex-patch-publish → PR
        │
        ▼
GHA: pipeline-zero-hop (mechanical hops + keep-warm)
        │
        ▼
junior-actuate (exception merges / re-dispatch intents)
```

Warmth = toolchain cache in a Codex Cloud Environment (~12h).  
Credentials never enter that Environment.

## Prerequisites (owner / PAT)

Expand the **actuation** identity (chief seat token, junior seat, or Actions),
not the worker sandbox:

| Capability | Why |
| --- | --- |
| `issues: write` | Queue issues, `@codex`, keep-warm, pager |
| `pull_requests: write` | Open/merge PRs via GHA |
| `contents: write` | Apply patches, push branches |
| Actions: Read and write + allow Actions to create PRs | Required for publish/actuate |
| Codex GitHub App installed on the target repo | App-path `@codex` |
| ChatGPT/Codex owner account with a Cloud Environment | Worker runtime |

Do **not** add secrets or env vars to the Codex Environment (invalidates warm cache).

## Install checklist (ordered)

### 1. Copy the kit into the target repo

From this skill repo:

```bash
# TARGET=/path/to/your/repo
rsync -a kit/ "$TARGET/"
# Review kit/.codex/cloud-setup.sh — slim it if the target is not infra-heavy
```

On Windows (PowerShell):

```powershell
Copy-Item -Recurse -Force .\kit\* $TARGET\
```

Or: `./scripts/install-into-target.sh /path/to/target-repo`

Commit on a branch, open a PR, merge to the default branch (Environment scripts
must live on the branch Codex checks out).

See [`kit/FILE_MANIFEST.md`](./kit/FILE_MANIFEST.md).

### 2. Wire Codex Cloud Environment (owner, Codex UI)

1. Codex → Environments → **this target repo** → caching **On**.
2. Setup script: `bash .codex/cloud-setup.sh`
3. Maintenance script: `bash .codex/cloud-maintenance.sh`
4. **No** environment variables. **No** secrets.
5. Record `ENV_ID` privately (control-center registry only; never commit).

Warmth does **not** transfer from ContinuityOps or from this skill repo.

### 3. Repo Settings → Actions → General

1. Workflow permissions: **Read and write permissions**
2. **Allow GitHub Actions to create and approve pull requests**

### 4. Seed labels

```bash
gh label create codex-dispatch   --color 1d76db --description "Codex task queue"
gh label create dispatching      --color fbca04 --description "Claimed for dispatch"
gh label create dispatched       --color 0e8a16 --description "Worker submitted"
gh label create dispatch-failed  --color b60205 --description "Warm/dispatch failed"
gh label create zh-dispatching   --color f9d0c4 --description "zero-hop claim"
gh label create zh-dispatched    --color c2e0c6 --description "zero-hop done"
gh label create chief-pager      --color b60205 --description "chief durable pager"
gh label create junior-exception --color d93f0b --description "junior exception wake"
```

Or run `pipeline-zero-hop` with `workflow_dispatch` hop `ensure-labels`.

### 5. Seed keep-warm issue

Create a sticky issue (number will become `KEEPWARM_ISSUE`):

- Title: `[keep-warm] Codex Cloud Environment`
- Body: records that warm stamp = latest Codex task / `@codex` smoke on this issue
- Pin it

Then set `KEEPWARM_ISSUE` in `.github/workflows/pipeline-zero-hop.yml` (default `4`
matches ContinuityOps). Re-commit if your issue number differs.

**Keep-warm carrier:** supervisor- or chief-authored `@codex` smoke on that issue
when stamp age > ~9h. Empirically, `github-actions[bot]` `@codex` may not get an
App reply — do not trust bot-only warm without a connector reply.

### 6. Seed chief pager issue

- Title: `[pager] chief-supervisor`
- Label: `chief-pager`
- First command on every chief wake:  
  `gh issue list --label chief-pager --state open`

### 7. First warm smoke

As an author allowed to dispatch (owner or chief), comment on the keep-warm issue:

```text
@codex keep-warm smoke: read the first line of README.md and reply verbatim.
Do not modify files. Do not open a PR.
```

Confirm the connector bot replies. Note the timestamp as warm evidence.

### 8. First real dispatch

1. Open an issue, label `codex-dispatch`.
2. Body: one atomic objective, allowed paths, baseline SHA, validation commands.
3. Comment with `@codex` + paste [`kit/docs/snippets/CODEX_DISPATCH_SNIPPET.zh.md`](./kit/docs/snippets/CODEX_DISPATCH_SNIPPET.zh.md).
4. Expect bot reply with `<!-- continuityops-patch-v1 -->` + fenced diff.
5. Expect GHA `codex-patch-publish` → `publish-ok` + PR URL.

### 9. Prove zero-hop / junior paths

| Proof | Signal |
| --- | --- |
| Publish → review dispatch | `publish-ok` creates/ensures D-037-style reviewer queue issue |
| Reviewer pass + CI | Merge lands on **candidate** branch (not `main` by default) |
| Keep-warm schedule | Cron / manual `keepwarm-check` when stamp >9h |
| Junior exception | `JR-EXCEPTION-*` issue + wake packet + D-042 markers |
| Chief page | `<!-- continuityops-chief-page-v1 -->` + `chief-pager` label |

Tune the hop graph for your repo — ContinuityOps includes portfolio judges and
`candidate/portfolio-<7sha>`. See [`profiles/`](./profiles/).

### 10. Chief steady-state

Read [`docs/ROLES.md`](./docs/ROLES.md) and [`docs/CONSTITUTION.md`](./docs/CONSTITUTION.md).
On every wake: drain `chief-pager`, then stream-boundary work only.
Do not become the mechanical hop timer — GHA owns that.

## Profiles

| Profile | Use when |
| --- | --- |
| [`profiles/minimal-core.md`](./profiles/minimal-core.md) | Warm + dispatch + publish + junior actuate; light/no council |
| [`profiles/continuityops.md`](./profiles/continuityops.md) | Full zero-hop + candidate + fresh council before `main` |

## Red lines (stop)

- Secrets inside Codex Environment
- Worker `codex login` / worker holds GitHub credentials
- Treating `make_pr` text as complete without patch marker / `publish-ok`
- Dispatching real work into a cold Environment
- Widening worker repo grants so they “can just push” (worker gets **data**, not permission)
- Minting human approval receipts from an agent seat

## Snippets (always paste)

- Patch footer: `kit/docs/snippets/CODEX_DISPATCH_SNIPPET.zh.md`
- Junior intents: `kit/docs/snippets/JUNIOR_ACTUATE_SNIPPET.zh.md`
- Pager: `kit/docs/snippets/PAGER_SNIPPET.zh.md`

## After install

Hand the chief:

1. This file’s permalink
2. Target `ENV_ID` (out of band)
3. Keep-warm issue URL
4. Chief pager issue URL
5. Which profile was chosen
