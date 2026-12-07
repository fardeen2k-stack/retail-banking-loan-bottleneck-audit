# 🏦 Retail Banking Loan Turnaround Time (TAT) & Bottleneck Audit

![Retail Banking Executive Dashboard](images/dashboard_preview.png)

## 📌 Executive Summary
A regional retail and commercial bank operating across the United Arab Emirates experienced rising customer abandonment and prolonged approval turnaround times (TAT). Acting as a **Business & Data Analyst**, I audited **2,500 loan applications** across 5 UAE regions (`Dubai`, `Abu Dhabi`, `Sharjah`, `Ajman`, `Ras Al Khaimah`) and 4 acquisition channels using **Python (Pandas)**, **SQL (SQLite)**, and **Power BI**.

The audit pinpointed the exact operational bottlenecks driving a **36.28% SLA breach rate** and **AED 45M in lost loan volume**, resulting in a concrete To-Be process redesign projected to cut turnaround times by over 35%.

---

## 🎯 Business Objectives & SLA Benchmarks
* **Unsecured Loans (`Personal Loan`, `Auto Loan`):** Target TAT $\le 72\text{ hours}$
* **Secured / Commercial Loans (`Home Loan`, `Business Loan`):** Target TAT $\le 144\text{ hours}$
* **Core Goals:**
  1. Measure end-to-end turnaround times and quantify SLA breach rates across loan types, channels, and customer segments.
  2. Isolate stage-level bottlenecks (`KYC Verification`, `Underwriting`, `Legal Valuation`, `Disbursement`).
  3. Quantify revenue leakage (`AED`) from customer drop-offs (`Dropped by Customer`).
  4. Define To-Be workflow improvements and automation requirements to eliminate delays.

---

## 🔍 Key Analytical Findings (Root Cause Analysis)

| KPI / Dimension | Audit Finding | Operational & Financial Impact |
| :--- | :--- | :--- |
| **Overall SLA Performance** | **36.28%** of applications breached SLA (`88.75 hrs` average TAT across 2,500 loans). | Over 1 in 3 applicants experienced delayed decisions, fueling mid-funnel churn. |
| **Lost Loan Volume** | **AED 45M** in loan applications abandoned (`Dropped by Customer`). | Direct loss in interest revenue and wasted customer acquisition cost (CAC). |
| **Stage-Level Bottleneck** | **Legal Valuation** (`61.3 hrs` avg) and **Underwriting** (`48.7 hrs` avg) dominate `Home Loans`. | Property valuation queues and manual credit reviews drive over 75% of secured loan TAT. |
| **Channel Friction** | **Partner DSA** (`90.0%` breach for Self-Employed) & **Branch Walk-In** (`85.0%`) lag digital channels. | Manual document scanning and CRM re-entry create severe front-end backlogs vs. `Web Portal` (`14.3%` breach for Salaried). |
| **Employment Risk** | **Self-Employed** (`85%–90%` offline breach) and **Freelancer** (`79.3%–87.0%`) face severe delays. | Missing trade licenses and incomplete bank statements trigger repeated document rework loops. |

### 📊 Stage-Level Processing Bottlenecks
![Average Processing Hours by Stage and Loan Type](images/stage_bottlenecks.png)

### 📊 SLA Breach Rate by Channel & Employment Type
![SLA Breach Rate by Channel and Employment Type](images/channel_sla_breach.png)

---

## 💡 Strategic Recommendations (To-Be Process Redesign)

1. **Automated OCR & UAE PASS / Open Banking Integration:**
   * Integrate UAE PASS identity verification and Open Banking APIs across Branch Walk-In and Partner DSA portals to auto-fetch Emirates ID and 6-month bank statements, cutting KYC time (`25.7–27.7 hrs`) by **60%+**.
2. **Dynamic Pre-Submission Document Checklist:**
   * Enforce conditional upload rules in the portal so `Self-Employed` and `Freelancer` applicants cannot submit without Trade Licenses and audited statements, eliminating rework loops.
3. **Straight-Through Processing (STP) for Prime Salaried Applicants:**
   * Auto-approve low-risk salaried applicants (`Credit Score >= 720` and clean debt-burden ratio), reducing `Underwriting` queue congestion (`48.6–48.7 hrs`) by **40%**.
4. **80% SLA Escalation Alerts & Parallel Legal Valuation:**
   * Trigger automated supervisor alerts at **80% of SLA threshold** (`58 hrs` unsecured / `115 hrs` secured) and initiate `Legal Valuation` in parallel with final credit underwriting for pre-qualified Home Loans.

---

## 🔄 Proposed To-Be Loan Workflow

```mermaid
flowchart LR
    A[Loan Application] --> B{Automated Pre-Check & UAE PASS}
    B -->|Missing Docs| C[Instant Applicant Prompt]
    B -->|Complete & Score >= 720| D[Straight-Through Approval]
    B -->|Score < 720| E[Manual Underwriting + Parallel Legal]
    D --> F[Disbursement < 24 Hrs]
    E --> G[80% SLA Alerting & Disbursement]
