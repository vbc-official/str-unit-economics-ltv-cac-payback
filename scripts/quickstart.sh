#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="384"
SKILL_SLUG="str-unit-economics-ltv-cac-payback"
REPO_URL="https://github.com/vbc-official/str-unit-economics-ltv-cac-payback.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "S&M Expense Breakdown" "Fully burdened SDR/AE/marketing salaries, commissions, ad spend, events, and GTM tools."
  printf '  - %s: %s\n' "Cohort Acquisition Counts" "New paying customers acquired per month by channel and segment."
  printf '  - %s: %s\n' "ARPA & Gross Margin" "Average revenue per account and true SaaS/product gross margin %."
  printf '  - %s: %s\n' "Churn & Retention Curve" "Monthly logo or revenue churn rate and empirical cohort survival data."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Channel-level fully loaded CAC and marginal CAC breakdown"
  printf '%s\n' "2. [ ] Gross-margin-adjusted LTV, LTV/CAC, and Payback Months table"
  printf '%s\n' "3. [ ] Paid vs organic disaggregation audit"
  printf '%s\n' "4. [ ] GTM budget reallocation recommendations by payback tier"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Compute Fully Loaded CAC by Channel"
  printf '   - %s\n' "Sum all direct and allocated S&M expenses for period (t-lag) matching the average sales cycle before conversion."
  printf '   - %s\n' "Divide total S&M cost by net new customers acquired in period (t), segmenting by paid vs organic."
  printf '%s\n' "2. Verify True Gross Margin"
  printf '   - %s\n' "Include hosting, third-party API/AI inference fees, payment processing, and customer support/onboarding labor in COGS."
  printf '   - %s\n' "Compute Gross Margin % = (Revenue - COGS) / Revenue per segment."
  printf '%s\n' "3. Calculate Margin-Adjusted LTV and Payback"
  printf '   - %s\n' "Compute LTV = (Monthly ARPA * Gross Margin %) / Monthly Revenue Churn Rate (cap lifetime at 5 years if churn is near zero)."
  printf '   - %s\n' "Compute CAC Payback Months = Fully Loaded CAC / (Monthly ARPA * Gross Margin %)."
  printf '%s\n' "4. Disaggregate Blended vs Paid Performance"
  printf '   - %s\n' "Separate organic/referral signups from paid acquisition so free traffic does not mask unprofitable paid ads."
  printf '   - %s\n' "Flag marginal CAC (cost of the next incremental customer) vs historical blended CAC."
  printf '%s\n' "5. Recommend GTM Allocation Actions"
  printf '   - %s\n' "Identify channels with Payback <= 12-18 months and LTV/CAC >= 3.0x for budget expansion."
  printf '   - %s\n' "Flag channels with Payback > 24 months or LTV/CAC < 2.0x for funnel repair or budget cuts."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Fully Loaded CAC = (Sales Salaries + Marketing Salaries + Ad Spend + Commissions + GTM Tools) / New Customers Acquired."
  printf '  * %s\n' "Margin-Adjusted LTV = (Monthly ARPA * Gross Margin %) / Monthly Churn Rate (or empirical 5-year cumulative gross profit)."
  printf '  * %s\n' "CAC Payback (Months) = CAC / (Monthly ARPA * Gross Margin %). Target <= 12 months (SMB) or <= 18 months (Enterprise)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
