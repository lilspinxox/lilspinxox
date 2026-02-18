# Crostini-Arch Baseline and Learning User Runbook

## Goal
Prepare this host for a dedicated learner account with continuous AI-assisted development using ChatGPT, Codex CLI, and an IDE.

## Files
- `scripts/00_audit_host.sh`
- `scripts/10_baseline_crostini_arch_root.sh`
- `scripts/20_stage_learning_user_root.sh`
- `scripts/30_bootstrap_learning_user.sh`
- `scripts/40_apply_learning_profile_root.sh`
- `scripts/50_install_vscode_extensions_root.sh`
- `scripts/60_install_maintenance_cron_root.sh` (optional)
- `scripts/70_install_desktop_launcher_root.sh`

## Execution Order
1. Audit current host (as current user):
```bash
cd /home/b4f/src/lilspin
bash scripts/00_audit_host.sh
```

2. Baseline system packages and sudo policy (root):
```bash
cd /home/b4f/src/lilspin
sudo bash scripts/10_baseline_crostini_arch_root.sh
```

3. Create/prepare dedicated learner account (root):
```bash
cd /home/b4f/src/lilspin
sudo bash scripts/20_stage_learning_user_root.sh <learner_username> /bin/bash
```

4. Bootstrap learner account settings (as learner user):
```bash
cd /home/b4f/src/lilspin
bash scripts/30_bootstrap_learning_user.sh "Learner Name" "learner@example.com"
```

5. Apply learner profile and permissive Codex/VS Code defaults (root):
```bash
cd /home/b4f/src/lilspin
sudo bash scripts/40_apply_learning_profile_root.sh <learner_username> <github_profile_url>
```

6. Install VS Code extensions (root, optional but recommended):
```bash
cd /home/b4f/src/lilspin
sudo bash scripts/50_install_vscode_extensions_root.sh <learner_username>
```

7. Install weekly maintenance reminders:
- Shell-login reminders are enabled by default in fish config.
- Optional cron reminders:
```bash
cd /home/b4f/src/lilspin
sudo bash scripts/60_install_maintenance_cron_root.sh <learner_username>
```

8. Install launcher `lilspin.desktop` (root):
```bash
cd /home/b4f/src/lilspin
sudo bash scripts/70_install_desktop_launcher_root.sh <learner_username>
```

## Optional hardening before handoff
- Disable passwordless behavior (if configured elsewhere).
- Keep `b4f` account admin-only; do not share credentials.
- For learner account, use separate git identity and API keys.
- Consider creating a dedicated workspace under `/home/<learner_username>/src`.

## Post-baseline manual steps
- Install IDE of choice (VS Code or Zed).
- Authenticate ChatGPT and Codex CLI.
- Clone starter repos into learner workspace.
- Run first-day exercises with repo-local `README` tasks.

## Safety Note
- The learner Codex profile is configured permissively (`approval_policy = "never"`, `sandbox_mode = "danger-full-access"`). This reduces prompts but removes guardrails. Use on trusted machines only.
