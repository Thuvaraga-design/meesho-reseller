# Meesho Reseller Growth & Alert Intelligence Pipeline

An end-to-end data analytics project that analyses reseller sales performance, calculates month-on-month revenue changes, identifies significant category-level changes, and generates structured business narratives for human review.

The project combines SQL, Python, automated validation, narrative generation, and Power BI visualisation to demonstrate a practical analytics workflow.

## Project Overview

This project explores reseller revenue performance across product categories and regions, with a focus on identifying monthly changes and supporting business investigation.

The workflow includes:

- SQL-based revenue and order analysis.
- Python-based data validation and month-on-month growth calculations.
- Threshold-based alert classification.
- Structured Context → Insight → Implication narratives.
- Reseller masking for external-facing narratives.
- A Power BI dashboard for interactive performance analysis.
- A mock agent runner that drafts messages for human approval without sending them.

## Workflow Architecture

```text
Seed Data
    |
    v
SQL Analysis (SQLite)
    |
    v
Monthly Revenue CSV
    |
    v
Python Growth Engine
    |
    v
Validation & Threshold Classification
    |
    v
Narrative Generation & Masking
    |
    v
Mock Agent Runner
    |
    v
Drafts for Human Approval
```

Power BI provides an interactive dashboard for exploring revenue, category, regional, and monthly performance.

## Dashboard Preview

The Power BI dashboard provides an interactive overview of revenue, orders, reseller count, category performance, monthly trends, and regional revenue.

![Meesho Reseller Sales Performance Dashboard](dashboard/dashboard_screenshot.png)

### Dashboard Features

- **Total Revenue:** ₹1.26M
- **Total Orders:** 900
- **Total Resellers:** 24
- Monthly Revenue Trend
- Orders by Category
- Revenue by Category
- Revenue by Region
- Category and Month slicers
- April-specific Ethnic Wear revenue contribution insight: 24.92%

The dashboard covers April to June and supports interactive exploration of the analysed sales data.

## Business Insights

- May recorded the highest total revenue among April, May, and June.
- Ethnic Wear revenue increased by 77.1% from April to May and declined by 58.74% from May to June.
- Ethnic Wear contributed 24.92% of April's total revenue.
- North recorded the highest regional revenue, followed closely by West and South, while East recorded the lowest revenue among the four regions.
- Significant revenue changes are flagged for investigation rather than treated as explanations of business performance.

# Root Cause Analysis (RCA) — Ethnic Wear Revenue Growth

## Business Problem

Ethnic Wear revenue increased significantly from April to May. The objective of this RCA was to investigate the drivers behind this growth by analyzing regional contribution, order metrics, reseller performance and product-level revenue distribution.

## 1. Regional Revenue Contribution

### FACT
Ethnic Wear revenue increased by 77.10% between April and May, representing a revenue increase of ₹80,586.84.

The West region contributed the largest share of the total revenue increase.

| Region | Revenue Increase | Growth % | Contribution to Total Increase |
|---|---:|---:|---:|
| West | ₹25,727.83 | 105.27% | 31.93% |
| South | ₹22,558.42 | 75.38% | 27.99% |
| East | ₹18,405.55 | 78.13% | 22.84% |
| North | ₹13,895.04 | 52.24% | 17.24% |

### INTERPRETATION
West was the largest contributor to Ethnic Wear revenue growth in absolute terms, contributing 31.93% of the total increase.

### POTENTIAL ACTION
Investigate reseller activity and product demand patterns in West to understand the factors associated with the revenue increase and identify opportunities for further analysis.

---

## 2. West Region Performance Analysis

### FACT

| Metric | April | May | Change |
|---|---:|---:|---:|
| Orders | 14 | 25 | +78.57% |
| Revenue | ₹24,438.88 | ₹50,166.71 | +105.27% |
| Average Revenue per Order | ₹1,745.63 | ₹2,006.67 | +14.95% |

### INTERPRETATION
Revenue growth in West coincided with a substantial increase in order count and an increase in average revenue per order. The increase in order count was proportionally larger than the increase in average revenue per order.

### POTENTIAL ACTION
Monitor order volume and average revenue per order separately to understand whether future growth is driven primarily by transaction volume or order value.

---

## 3. Reseller-Level Contribution Analysis

### FACT

The reseller-level analysis identified RS019 and RS022 as the two largest contributors to the West region's revenue increase.

| Reseller | Revenue Increase | Contribution to West Increase |
|---|---:|---:|
| RS019 | ₹8,217.18 | 31.94% |
| RS022 | ₹6,875.70 | 26.72% |
| RS023 | ₹5,889.01 | 22.88% |
| RS021 | ₹2,623.92 | 10.19% |
| RS020 | ₹2,122.02 | 8.24% |

RS019 and RS022 together contributed approximately 58.66% of the West region's revenue increase.

### INTERPRETATION
Revenue growth within West was concentrated among a small number of resellers. RS019 and RS022 represented the largest combined contribution to the regional increase.

### POTENTIAL ACTION
Prioritize further investigation of RS019 and RS022 to understand their order patterns and product-level performance. Validate findings against additional months before applying them to broader reseller strategies.

---

## 4. RS019 Performance Drill-Down

### FACT

| Metric | April | May |
|---|---:|---:|
| Orders | 3 | 5 |
| Total Quantity | 3 | 10 |
| Revenue | ₹2,635.80 | ₹10,852.98 |
| Average Revenue per Order | ₹878.60 | ₹2,170.60 |
| Average Revenue per Unit | ₹878.60 | ₹1,085.30 |

RS019's revenue increased by 311.75% from April to May.

### INTERPRETATION
RS019's revenue growth coincided with increases in order count, quantity and average revenue per order.

Average revenue per unit also increased, although this metric may be influenced by product mix and cannot be interpreted as a pure price increase.

### POTENTIAL ACTION
Investigate product mix, order patterns and demand across subsequent months to determine whether this growth pattern is sustained.

---

## 5. Product-Level Revenue Distribution — RS019

### FACT

RS019 generated ₹10,852.98 in May Ethnic Wear revenue across five product records.

| Product | May Revenue | Contribution |
|---|---:|---:|
| Ethnic Wear Item 154 | ₹3,931.95 | 36.23% |
| Ethnic Wear Item 261 | ₹2,722.86 | 25.09% |
| Ethnic Wear Item 477 | ₹2,236.10 | 20.60% |
| Ethnic Wear Item 976 | ₹1,495.99 | 13.78% |
| Ethnic Wear Item 549 | ₹466.08 | 4.29% |

The top three products accounted for approximately 81.92% of RS019's May revenue.

### INTERPRETATION
RS019's May revenue was concentrated among three of the five product records, with Item 154 contributing the largest share at 36.23%.

### POTENTIAL ACTION
Review the availability and demand patterns of the top contributing products and monitor their performance in subsequent months before making inventory or assortment decisions.

---

## 6. Analytical Approach

The RCA was performed using SQL-based analysis across multiple levels:

- Regional revenue comparisons using conditional aggregation.
- Revenue growth and contribution calculations.
- Order count and average revenue per order analysis.
- Reseller-level revenue comparison.
- Reseller drill-down using quantity, order count and revenue metrics.
- Product-level revenue contribution analysis.
- Contribution percentages and rankings calculated in SQL using CTEs and window functions (`SUM() OVER()`, `RANK()`, `LAG()`); see `part1_sql/rca_cte_window.sql`.

Revenue was calculated as:

`Revenue = Quantity × Unit Price`

Regional analysis required joining the orders table with the resellers table using `reseller_id`.

## 7. Key Takeaways

- Ethnic Wear revenue increased by 77.10% from April to May.
- West contributed 31.93% of the total revenue increase.
- West revenue growth coincided with increased order volume and average revenue per order.
- RS019 and RS022 contributed approximately 58.66% of West's revenue increase.
- RS019's revenue growth was associated with increases in order count, quantity and average revenue per order.
- Three product records accounted for approximately 81.92% of RS019's May revenue.

This analysis demonstrates a structured approach to business problem-solving through data exploration, regional comparison, reseller-level investigation and product-level analysis. Findings represent observed patterns in the available dataset and do not establish causation.

## Technology Stack

- **SQL / SQLite:** Revenue aggregation, category analysis, regional comparisons, and reseller analysis.
- **Python:** Input validation, MoM growth calculations, threshold logic, narrative processing, and testing.
- **Power BI:** Dashboard development and interactive visualisation.
- **CSV:** Data exchange between analysis and pipeline components.
- **pytest:** Automated testing.
- CTEs and window functions

## Project Safeguards

- **Input validation:** Invalid monthly revenue feeds are checked before processing.
- **Threshold handling:** Revenue changes are classified using a defined 8% threshold, with exact-boundary cases escalated for human review.
- **Draft limits:** The mock agent runner drafts messages for a maximum of three flagged categories to limit notification volume.
- **Human approval:** Generated messages are drafts and are not automatically sent.
- **Privacy:** Reseller names are masked in external-facing narratives.
- **No external API dependency:** The workflow operates locally without API keys or external messaging services.

## Requirements

- Python 3
- pytest

Install pytest from the project root:

```powershell
python -m pip install pytest
```

## Regenerate the Dataset

From the project root, run:

```powershell
python data/generate_seed_data.py
```

This regenerates the reseller and order CSV files and the SQLite database in the `data/` folder. The script uses a fixed random seed, so the generated data is repeatable.

## Run Every Part in Order

Run each command from the project root.

### Part 1 — SQL Analysis

The seed-generation command above creates `data/meesho_reseller.db`. Run the queries in `part1_sql/queries.sql` against that database using SQLite.

Export the monthly category revenue query results to:

```text
part1_sql/output/monthly_category_revenue.csv
```

Parts 2 and 4 use this CSV.

### Part 2 — Growth Engine

Run the Part 2 tests:

```powershell
python -m pytest -q part2_engine/test_growth_engine.py
```

This part validates revenue feeds, calculates month-on-month growth, and classifies changes against the 8% threshold.

### Part 3 — Narrative and Masking

Run the Part 3 tests:

```powershell
python -m pytest -q part3_narrative/test_masking.py
```

The reusable narrative prompt is in `part3_narrative/prompt_pack.md`.

Worked examples and narrative documentation are in `part3_narrative/narrative_report.md` and `part3_narrative/business_insight.md`.

### Part 4 — Mock Agent Runner

Run the Part 4 tests:

```powershell
python -m pytest -q part4_agent/test_mock_agent_runner.py
```

Run the May scenario:

```powershell
python -m part4_agent.mock_agent_runner May part1_sql/output/monthly_category_revenue.csv part1_sql/output/monthly_category_revenue.csv
```

Run the June scenario:

```powershell
python -m part4_agent.mock_agent_runner June part1_sql/output/monthly_category_revenue.csv part1_sql/output/monthly_category_revenue.csv
```

Check the invalid-feed hard stop:

```powershell
python -m part4_agent.mock_agent_runner July part1_sql/output/monthly_category_revenue.csv part2_engine/fixtures/corrupted_feed.csv
```

Each run prints one JSON object. The runner validates the feeds, calculates and sorts flagged changes by absolute percentage, drafts messages for at most the top three categories, and records suppressed or exact-boundary categories separately. Drafts are held for human approval. No messages are sent.

### Run the Complete Test Suite

Run all project tests from the root:

```powershell
python -m pytest -q
```

## Testing

Automated tests verify:

- Month-on-month growth calculations.
- Threshold classification.
- Exact 8% boundary escalation.
- Valid and corrupted feed validation.
- May and June category classification.
- Flag ranking and draft limits.
- Suppression of categories beyond the draft limit.
- Invalid-feed hard stop behaviour.
- Human approval hold behaviour.

## API Keys and External Services

The complete pipeline runs with **zero API keys set**.

It uses local Python code, SQLite, CSV files, and a prompt-pack template. It makes no network or API calls and does not connect to a messaging service.

## Workflow Pattern

- **Part 1 → Part 2:** Compute real numbers with SQL first, then hand the verified revenue data to the growth engine.
- **Part 2:** Validate inputs before calculating metrics, then apply a clear threshold decision.
- **Part 3:** Turn verified results into a Context → Insight → Implication narrative, with masking rules for reseller information.
- **Part 4:** Follow an Intake → Summary → Report Draft → Validate flow: validate the feed, summarize category changes, draft a capped number of messages, and hold them for human approval.

## Project Structure

```text
.
├── dashboard/
│   ├── dashboard_screenshot.png
│   └── Meesho_Reseller_Sales_Dashboard.pbix
├── data/
│   ├── generate_seed_data.py
│   ├── orders.csv
│   ├── resellers.csv
│   └── meesho_reseller.db
├── part1_sql/
│   ├── queries.sql
│   └── output/
├── part2_engine/
│   ├── growth_engine.py
│   ├── test_growth_engine.py
│   └── fixtures/
├── part3_narrative/
│   ├── business_insight.md
│   ├── masking.py
│   ├── prompt_pack.md
│   ├── narrative_report.md
│   └── test_masking.py
├── part4_agent/
│   ├── agent_spec.md
│   ├── mock_agent_runner.py
│   └── test_mock_agent_runner.py
├── .gitignore
└── README.md
```
