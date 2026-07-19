# Kit file manifest

Copy everything under `kit/` to the **target repository root** (merge paths).

| Relative path | Role |
| --- | --- |
| `.codex/cloud-setup.sh` | Codex Environment setup (paste path in UI) |
| `.codex/cloud-maintenance.sh` | Codex Environment maintenance |
| `.codex/README.md` | Environment wiring notes |
| `.github/workflows/codex-patch-publish.yml` | D-034 mechanical publisher |
| `.github/workflows/junior-actuate.yml` | D-042 intent actuator |
| `.github/workflows/pipeline-zero-hop.yml` | D-047 hops + keep-warm check |
| `.github/workflows/codex-keepwarm.yml` | Experimental; workflow_dispatch only |
| `scripts/extract-codex-patch.sh` | Patch extractor for publish workflow |
| `scripts/parse-junior-actuate.py` | Intent parser for junior-actuate |
| `scripts/pipeline/*.mjs` | Zero-hop parsers / helpers |
| `scripts/pipeline/parsers.test.mjs` | Optional parser tests (`node --test`) |
| `scripts/Invoke-CodexCloudWarm.ps1` | Fallback control-center warm gate |
| `scripts/Register-CodexCloudEnvironment.ps1` | Fallback local ENV registry |
| `scripts/Publish-CodexCloudTask.ps1` | Fallback publish helper |
| `scripts/Watch-CodexDispatchQueue.ps1` | Fallback queue poller |
| `docs/snippets/CODEX_DISPATCH_SNIPPET.zh.md` | Required `@codex` footer |
| `docs/snippets/JUNIOR_ACTUATE_SNIPPET.zh.md` | Junior intent templates |
| `docs/snippets/PAGER_SNIPPET.zh.md` | Chief/junior pager templates |

## Post-copy edits in the target repo

1. Set `KEEPWARM_ISSUE` in `pipeline-zero-hop.yml` to your keep-warm issue number.
2. Slim `.codex/cloud-setup.sh` if you do not need Terraform/AWS/Ralphy.
3. Align candidate-branch naming / council hops with your chosen profile.
4. Ensure a `validate` / `contracts` (or equivalent) check exists if junior merge
   gating expects those check-run names — adjust `junior-actuate.yml` if needed.
