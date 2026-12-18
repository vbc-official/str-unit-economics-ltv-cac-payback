#!/usr/bin/env python3
"""Python runner and input validator for str-unit-economics-ltv-cac-payback."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "384",
  "slug": "str-unit-economics-ltv-cac-payback",
  "title": "Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback)",
  "description": "Audits customer-level unit economics by calculating fully loaded CAC, gross-margin-adjusted LTV, LTV/CAC ratio, and CAC payback months across acquisition channels.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "S&M Expense Breakdown",
      "detail": "Fully burdened SDR/AE/marketing salaries, commissions, ad spend, events, and GTM tools."
    },
    {
      "field": "Cohort Acquisition Counts",
      "detail": "New paying customers acquired per month by channel and segment."
    },
    {
      "field": "ARPA & Gross Margin",
      "detail": "Average revenue per account and true SaaS/product gross margin %."
    },
    {
      "field": "Churn & Retention Curve",
      "detail": "Monthly logo or revenue churn rate and empirical cohort survival data."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Compute Fully Loaded CAC by Channel",
      "actions": [
        "Sum all direct and allocated S&M expenses for period (t-lag) matching the average sales cycle before conversion.",
        "Divide total S&M cost by net new customers acquired in period (t), segmenting by paid vs organic."
      ]
    },
    {
      "stepTitle": "Verify True Gross Margin",
      "actions": [
        "Include hosting, third-party API/AI inference fees, payment processing, and customer support/onboarding labor in COGS.",
        "Compute Gross Margin % = (Revenue - COGS) / Revenue per segment."
      ]
    },
    {
      "stepTitle": "Calculate Margin-Adjusted LTV and Payback",
      "actions": [
        "Compute LTV = (Monthly ARPA * Gross Margin %) / Monthly Revenue Churn Rate (cap lifetime at 5 years if churn is near zero).",
        "Compute CAC Payback Months = Fully Loaded CAC / (Monthly ARPA * Gross Margin %)."
      ]
    },
    {
      "stepTitle": "Disaggregate Blended vs Paid Performance",
      "actions": [
        "Separate organic/referral signups from paid acquisition so free traffic does not mask unprofitable paid ads.",
        "Flag marginal CAC (cost of the next incremental customer) vs historical blended CAC."
      ]
    },
    {
      "stepTitle": "Recommend GTM Allocation Actions",
      "actions": [
        "Identify channels with Payback <= 12-18 months and LTV/CAC >= 3.0x for budget expansion.",
        "Flag channels with Payback > 24 months or LTV/CAC < 2.0x for funnel repair or budget cuts."
      ]
    }
  ],
  "rules": [
    "Fully Loaded CAC = (Sales Salaries + Marketing Salaries + Ad Spend + Commissions + GTM Tools) / New Customers Acquired.",
    "Margin-Adjusted LTV = (Monthly ARPA * Gross Margin %) / Monthly Churn Rate (or empirical 5-year cumulative gross profit).",
    "CAC Payback (Months) = CAC / (Monthly ARPA * Gross Margin %). Target <= 12 months (SMB) or <= 18 months (Enterprise)."
  ],
  "pitfalls": [
    "Calculating LTV using revenue instead of gross profit, overstating LTV by 20-50%.",
    "Excluding sales salaries and commissions from CAC and reporting only ad spend ('media CAC').",
    "Using a 1% monthly churn assumption from 3 months of data without checking long-term cohort decay."
  ],
  "checklist": [
    "Channel-level fully loaded CAC and marginal CAC breakdown",
    "Gross-margin-adjusted LTV, LTV/CAC, and Payback Months table",
    "Paid vs organic disaggregation audit",
    "GTM budget reallocation recommendations by payback tier"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
