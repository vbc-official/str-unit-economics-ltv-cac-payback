# Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback) (Kiểm toán kinh tế học đơn vị: Biên đóng góp, LTV/CAC và thời gian hoàn vốn)

> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-unit-economics-ltv-cac-payback` | **License:** MIT

- **EN:** Audits customer-level unit economics by calculating fully loaded CAC, gross-margin-adjusted LTV, LTV/CAC ratio, and CAC payback months across acquisition channels.
- **VI:** **Kiểm toán kinh tế học đơn vị: Biên đóng góp, LTV/CAC và thời gian hoàn vốn** - Đánh giá hiệu quả kinh tế trên từng khách hàng bằng cách tính đầy đủ chi phí CAC, LTV điều chỉnh theo biên lợi nhuận gộp, tỷ lệ LTV/CAC và số tháng hoàn vốn theo từng kênh.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback)** (**Kiểm toán kinh tế học đơn vị: Biên đóng góp, LTV/CAC và thời gian hoàn vốn**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Evaluating whether scaling paid acquisition or outbound sales will create profitable growth or accelerate burn.
- Preparing unit economics slides for Series A/B investors who scrutinize payback and gross margin.
- Comparing efficiency across self-serve, inbound, outbound, and partner GTM channels.

**Sample Prompts (EN / VI):**
- *"Use `str-unit-economics-ltv-cac-payback` to execute Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback) for my current project."*
- *"Áp dụng skill `str-unit-economics-ltv-cac-payback` (Kiểm toán kinh tế học đơn vị: Biên đóng góp, LTV/CAC và thời gian hoàn vốn) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback)."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Include all fully loaded sales and marketing costs (salaries, commissions, tools, agency fees, ad spend) in CAC.
- Always multiply revenue LTV by Gross Margin % so high-COGS businesses do not overstate lifetime value.
- Measure CAC Payback in months of Gross Margin, not top-line revenue.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **S&M Expense Breakdown** | Fully burdened SDR/AE/marketing salaries, commissions, ad spend, events, and GTM tools. |
| **Cohort Acquisition Counts** | New paying customers acquired per month by channel and segment. |
| **ARPA & Gross Margin** | Average revenue per account and true SaaS/product gross margin %. |
| **Churn & Retention Curve** | Monthly logo or revenue churn rate and empirical cohort survival data. |

**Sample JSON Payload (`input.json`):**
```json
{
  "S&M Expense Breakdown": "<Fully burdened SDR/AE/marketing salaries, commis>",
  "Cohort Acquisition Counts": "<New paying customers acquired per month by chann>",
  "ARPA & Gross Margin": "<Average revenue per account and true SaaS/produc>",
  "Churn & Retention Curve": "<Monthly logo or revenue churn rate and empirical>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Compute Fully Loaded CAC by Channel
  - Sum all direct and allocated S&M expenses for period (t-lag) matching the average sales cycle before conversion.
  - Divide total S&M cost by net new customers acquired in period (t), segmenting by paid vs organic.

### Step 2: Verify True Gross Margin
  - Include hosting, third-party API/AI inference fees, payment processing, and customer support/onboarding labor in COGS.
  - Compute Gross Margin % = (Revenue - COGS) / Revenue per segment.

### Step 3: Calculate Margin-Adjusted LTV and Payback
  - Compute LTV = (Monthly ARPA * Gross Margin %) / Monthly Revenue Churn Rate (cap lifetime at 5 years if churn is near zero).
  - Compute CAC Payback Months = Fully Loaded CAC / (Monthly ARPA * Gross Margin %).

### Step 4: Disaggregate Blended vs Paid Performance
  - Separate organic/referral signups from paid acquisition so free traffic does not mask unprofitable paid ads.
  - Flag marginal CAC (cost of the next incremental customer) vs historical blended CAC.

### Step 5: Recommend GTM Allocation Actions
  - Identify channels with Payback <= 12-18 months and LTV/CAC >= 3.0x for budget expansion.
  - Flag channels with Payback > 24 months or LTV/CAC < 2.0x for funnel repair or budget cuts.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Fully Loaded CAC = (Sales Salaries + Marketing Salaries + Ad Spend + Commissions + GTM Tools) / New Customers Acquired.
- Margin-Adjusted LTV = (Monthly ARPA * Gross Margin %) / Monthly Churn Rate (or empirical 5-year cumulative gross profit).
- CAC Payback (Months) = CAC / (Monthly ARPA * Gross Margin %). Target <= 12 months (SMB) or <= 18 months (Enterprise).

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Calculating LTV using revenue instead of gross profit, overstating LTV by 20-50%.
- [!] Excluding sales salaries and commissions from CAC and reporting only ad spend ('media CAC').
- [!] Using a 1% monthly churn assumption from 3 months of data without checking long-term cohort decay.

### Verification Checklist
- [ ] Channel-level fully loaded CAC and marginal CAC breakdown
- [ ] Gross-margin-adjusted LTV, LTV/CAC, and Payback Months table
- [ ] Paid vs organic disaggregation audit
- [ ] GTM budget reallocation recommendations by payback tier

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/str-unit-economics-ltv-cac-payback.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\str-unit-economics-ltv-cac-payback` (Windows) or `~/.gemini/config/plugins/str-unit-economics-ltv-cac-payback` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/str-unit-economics-ltv-cac-payback/` into `.agents/skills/str-unit-economics-ltv-cac-payback` or `.claude/skills/str-unit-economics-ltv-cac-payback`.

### Repository Layout / Cấu trúc tệp
```text
str-unit-economics-ltv-cac-payback/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/str-unit-economics-ltv-cac-payback/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
