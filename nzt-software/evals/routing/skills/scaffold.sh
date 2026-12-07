#!/usr/bin/env bash
set -euo pipefail
bash "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/../../_fixtures/project.sh" "$PWD"

# A project skill with findings for every rule the audit checks.
mkdir -p "$PWD/.claude/skills/weekly"
cat > "$PWD/.claude/skills/weekly/SKILL.md" <<'MD'
---
name: Weekly_Report
description: I write the weekly report for Acme: every Friday, from the sales sheet.
---

# Weekly report

- Open C:\Users\juan\reports\acme-sales.xlsx and also email the summary to juan@example.com.
- Write the report.
- Make it good.
MD
