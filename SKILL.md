---
name: str-unit-economics-ltv-cac-payback
description: >-
  Use when: Evaluating whether scaling paid acquisition or outbound sales will create profitable growth or accelerate burn. Audits customer-level unit economics by calculating fully loaded CAC, gross-margin-adjusted LTV, LTV/CAC ratio, and CAC payback months across acquisition channels. Produces: Channel-level fully loaded CAC and marginal CAC breakdown. | Kích hoạt khi cần: Kiểm toán kinh tế học đơn vị: Biên đóng góp, LTV/CAC và thời gian hoàn vốn - Đánh giá hiệu quả kinh tế trên từng khách hàng bằng cách tính đầy đủ chi phí CAC, LTV điều chỉnh theo biên lợi nhuận gộp, tỷ lệ LTV/CAC và số tháng hoàn vốn theo từng kênh..
---

# Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback) (Kiểm toán kinh tế học đơn vị: Biên đóng góp, LTV/CAC và thời gian hoàn vốn)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-unit-economics-ltv-cac-payback`
> **VI Summary:** Đánh giá hiệu quả kinh tế trên từng khách hàng bằng cách tính đầy đủ chi phí CAC, LTV điều chỉnh theo biên lợi nhuận gộp, tỷ lệ LTV/CAC và số tháng hoàn vốn theo từng kênh.

## 1. When to Use / Khi nào kích hoạt
- Evaluating whether scaling paid acquisition or outbound sales will create profitable growth or accelerate burn.
- Preparing unit economics slides for Series A/B investors who scrutinize payback and gross margin.
- Comparing efficiency across self-serve, inbound, outbound, and partner GTM channels.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Include all fully loaded sales and marketing costs (salaries, commissions, tools, agency fees, ad spend) in CAC.
- Always multiply revenue LTV by Gross Margin % so high-COGS businesses do not overstate lifetime value.
- Measure CAC Payback in months of Gross Margin, not top-line revenue.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **S&M Expense Breakdown** | Fully burdened SDR/AE/marketing salaries, commissions, ad spend, events, and GTM tools. |
| **Cohort Acquisition Counts** | New paying customers acquired per month by channel and segment. |
| **ARPA & Gross Margin** | Average revenue per account and true SaaS/product gross margin %. |
| **Churn & Retention Curve** | Monthly logo or revenue churn rate and empirical cohort survival data. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Fully Loaded CAC = (Sales Salaries + Marketing Salaries + Ad Spend + Commissions + GTM Tools) / New Customers Acquired.
- Margin-Adjusted LTV = (Monthly ARPA * Gross Margin %) / Monthly Churn Rate (or empirical 5-year cumulative gross profit).
- CAC Payback (Months) = CAC / (Monthly ARPA * Gross Margin %). Target <= 12 months (SMB) or <= 18 months (Enterprise).

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Calculating LTV using revenue instead of gross profit, overstating LTV by 20-50%.
- [!] Excluding sales salaries and commissions from CAC and reporting only ad spend ('media CAC').
- [!] Using a 1% monthly churn assumption from 3 months of data without checking long-term cohort decay.

### Verification Checklist
- [ ] Channel-level fully loaded CAC and marginal CAC breakdown
- [ ] Gross-margin-adjusted LTV, LTV/CAC, and Payback Months table
- [ ] Paid vs organic disaggregation audit
- [ ] GTM budget reallocation recommendations by payback tier
