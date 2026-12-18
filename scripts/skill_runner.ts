import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
