# Crostini-Arch Baseline and Learning User Runbook

## Goal
Prepare this host for a dedicated learner account with continuous AI-assisted development using ChatGPT, Codex CLI, and an IDE.

## Files
- `scripts/00_audit_host.sh`
- `scripts/10_baseline_crostini_arch_root.sh`
- `scripts/20_stage_learning_user_root.sh`
- `scripts/30_bootstrap_learning_user.sh`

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
