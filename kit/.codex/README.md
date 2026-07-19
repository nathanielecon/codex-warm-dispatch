# Codex Cloud Environment (keep-warm)

Codex caches Environment setup ~12 hours. Warmth is **per Environment / target
repo**. Copying this skill repo does not warm your application repo.

## Wire once (owner, Codex web UI)

1. Codex → Environments → `<owner>/<target-repo>` → caching **On**.
2. Setup script: `bash .codex/cloud-setup.sh`
3. Maintenance script: `bash .codex/cloud-maintenance.sh`
4. **No** environment variables. **No** secrets.
5. Register `ENV_ID` only on the control-center machine (never commit).

## Default setup contents

The bundled `cloud-setup.sh` is ContinuityOps-shaped (Node, pwsh, Terraform,
AWS CLI, Ralphy). For a non-infra target, replace with a minimal install
(git, jq, node) before first Environment save — changing setup later busts cache.

## Warm gate

- **App path:** latest Codex activity on the keep-warm issue; smoke `@codex` if >9h.
- **Fallback path:** `Invoke-CodexCloudWarm.ps1` on the owner control-center.
