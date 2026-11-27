# Meesho Reseller Growth & Alert Intelligence Pipeline
## Business Insights & Dashboard Narrative Report

## 1. Business Context
This project analyses revenue performance across product categories and regions over time. The objective is to help business stakeholders identify revenue trends, compare category and regional performance, and spot significant month-over-month (MoM) changes that may require investigation.

The project combines SQL analysis, Python-based data validation and growth calculations, structured narrative generation, and a Power BI dashboard.

## 2. Business Questions
The analysis and dashboard are designed to help answer:
- How does total revenue change month over month?
- Which month recorded the highest total revenue in the analysed period?
- How does revenue compare across product categories?
- How does revenue compare across the four regions?
- What proportion of total revenue is contributed by a selected category?
- Which category-level revenue changes exceed the alert threshold and warrant review?

## 3. Analysis Workflow
### SQL Analysis
SQL queries were used to aggregate revenue and orders, compare categories and regions, examine monthly performance, and identify top resellers using an aggregation-based filter.

### Python Growth and Validation Logic
The Python component validates the monthly input files and calculates MoM revenue change. It applies a threshold-based classification to support consistent alerting.

### Narrative Generation
The narrative framework uses a consistent Context, Insight, and Implication structure. Narratives are intended to describe verified changes and propose checks, not to claim causes that are not established by the data.

### Power BI Dashboard
The completed Power BI dashboard provides an interactive overview of reseller sales performance across April, May, and June. It enables stakeholders to explore revenue trends, category-level order distribution, category revenue, and regional revenue using interactive Category and Month slicers.

#### Dashboard Overview

**Dashboard Title:** Meesho | Reseller Sales Performance

#### KPI Cards

- **Total Revenue:** ₹1.26M
- **Total Orders:** 900
- **Total Resellers:** 24

The KPI cards provide a quick overview of business performance for the selected reporting period and filter selections.

#### Interactive Filters

- **Category:** Filters dashboard visuals by product category.
- **Month:** Filters dashboard visuals by month.

These slicers allow stakeholders to explore performance across selected categories and time periods.

#### Dashboard Visualisations

1. **Monthly Revenue Trend — Line Chart:** Displays revenue across April, May, and June to identify monthly changes and trends.
2. **Orders by Category — Donut Chart:** Shows the distribution of total orders across the five categories, with total orders displayed in the centre.
3. **Revenue by Category — Horizontal Bar Chart:** Compares revenue across product categories in descending order.
4. **Revenue by Region — Horizontal Bar Chart:** Compares revenue across North, South, East, and West.
5. **April Category Insight — Insight Card:** Highlights the verified finding that Ethnic Wear contributed 24.92% of April's total revenue. The card is a fixed April-specific observation and is not intended to dynamically respond to the Month slicer.

#### Dashboard Design Decisions

- KPI cards are positioned at the top for quick performance assessment.
- Category and Month slicers are grouped together for interactive analysis.
- A line chart is used to represent monthly revenue trends.
- A donut chart is used to represent the proportion of orders across categories.
- Horizontal bar charts support clear comparison of category and regional performance.
- Consistent colours, aligned visuals, and a structured layout improve readability and visual consistency.
- A fixed April-specific insight card was included to highlight a verified SQL finding without introducing an additional chart.

## 4. Dashboard Interpretation and Verified Findings

### 4.1 Total Revenue by Month
The monthly totals in the analysed data are:
- April: INR 419,417.43
- May: INR 444,594.25
- June: INR 398,055.24

May recorded the highest total revenue among these three months. The dashboard uses a line chart to display the monthly revenue trend across April, May, and June. The straight-line connection between monthly data points helps visualise changes over time without implying unnecessary smoothing. The y-axis should start at zero to avoid exaggerating differences; a 3D chart is unnecessary, and a legend is not needed for a single revenue series.

### 4.2 Ethnic Wear — April to May
**Context:** Ethnic Wear revenue is compared between April and May.

**Insight:** Ethnic Wear revenue increased from INR 104,520.77 in April to INR 185,107.61 in May, a 77.1% month-on-month increase. The category is flagged because the MoM change exceeds the defined threshold.

**Implication:** The increase may be associated with stronger customer demand, higher product availability, or successful promotional activity, but the revenue data alone does not establish the cause. The regional manager should check inventory availability, order trends, and relevant sales or campaign records for Ethnic Wear between April and May.

### 4.3 Ethnic Wear — May to June
**Context:** Ethnic Wear revenue is compared between May and June.

**Insight:** Ethnic Wear revenue decreased from INR 185,107.61 in May to INR 76,371.53 in June, a -58.74% month-on-month change. The category is flagged because the absolute MoM change exceeds the defined threshold.

**Implication:** The decline may be associated with reduced customer demand, lower product availability, or weaker promotional activity, but the revenue data alone does not establish the cause. The regional manager should check inventory availability, order trends, and relevant sales or campaign records for Ethnic Wear between May and June.

### 4.4 Ethnic Wear Revenue Share in April
Ethnic Wear contributed INR 104,520.77 of April's total revenue of INR 419,417.43, representing 24.92%.

Ethnic Wear contributed 24.92% of April's total revenue. This finding was derived from the SQL analysis and incorporated into the Power BI dashboard as a fixed April-specific insight card to highlight category revenue contribution during the selected month.

### 4.5 Revenue by Region
The regional revenue totals are:
- East: INR 275,098.45
- North: INR 337,125.46
- South: INR 316,736.68
- West: INR 333,106.33

A horizontal bar chart is used to compare revenue across the four regions. Starting the revenue axis at zero supports an honest comparison, and direct region labels eliminate the need for an unnecessary legend.

## 5. Alert Decision Rule
A category is eligible for an automatically drafted flagged-category narrative only when `abs(mom_pct) > 8.0%` and `is_flagged()` returns `flagged`.

- If `abs(mom_pct) < 8.0%`, the category is `not_flagged` and no flagged narrative is generated.
- If `abs(mom_pct) == 8.0%`, the category is `escalate_exact_boundary` and must be sent for human review.
- The alert classification indicates the magnitude of the revenue change; it does not explain the cause.

## 6. Top-Reseller Narrative and Masking Policy
The Part 1 HAVING query identified five top resellers based on total revenue. The external-facing narrative masks each reseller using its region and approved alias rather than exposing the raw reseller name.

- West region — ALIAS-19: INR 75,295.09
- West region — ALIAS-22: INR 73,882.33
- South region — ALIAS-12: INR 69,936.46
- North region — ALIAS-06: INR 64,238.97
- North region — ALIAS-05: INR 61,825.02

The regional team can use these masked identifiers to review the corresponding reseller performance while keeping raw reseller names out of external-facing summaries.

The final narrative is checked against the complete list of raw reseller names using `assert_no_raw_names_leak()`. Expected result: `True`.

## 7. Refinement Checklist
- **Specificity — PASS:** The narratives use verified category, month, revenue and MoM values.
- **Audience fit — PASS:** Narratives focus on the business change and practical next steps relevant to a regional manager.
- **Completeness — PASS:** Narratives contain Context, Insight and Implication.
- **Actionability — PASS:** Implications specify checks such as inventory availability, order trends and sales or campaign records.
- **Privacy — PASS:** Reseller names are masked in external-facing narratives and a leak check is performed.

## 8. Business Recommendations

Based on the observed performance patterns, the following actions are suggested for further business investigation:

- **Monthly performance review:** Investigate the factors associated with the revenue increase in May and the decline in June.
- **Category performance review:** Evaluate product availability, sales trends, and customer demand across categories.
- **Regional analysis:** Review regional revenue differences to identify opportunities for further investigation, particularly in the East region.
- **Order and revenue comparison:** Analyse average order value and product mix to better understand the relationship between order volume and revenue.
- **Continuous monitoring:** Use the dashboard's Category and Month slicers to monitor performance during periodic business reviews.

These recommendations are investigative actions based on observed performance. They do not establish the causes of the revenue differences.

## 9. Limitations and Cautions
- Revenue changes alone do not establish why performance changed.
- Revenue is not the same as profit or profitability.
- A threshold-based flag indicates a large change, not necessarily a business problem or success.
- The May and June Ethnic Wear narratives recommend investigation rather than asserting causation.
- The findings in this report are limited to the figures and period documented here.
- The Power BI dashboard provides descriptive analysis and does not include forecasting or predictive modelling.
- The dashboard covers April to June, so additional periods are required to assess longer-term performance patterns.

## 10. Conclusion

This project demonstrates an end-to-end data analytics workflow combining SQL analysis, Python-based data validation and growth calculations, structured narrative generation, and Power BI visualisation.

The dashboard provides an interactive overview of reseller sales performance across months, product categories, and regions. It enables stakeholders to explore revenue and order patterns using Category and Month filters and supports further business investigation.

The project also incorporates threshold-based alert logic, input validation, narrative refinement, and reseller masking to demonstrate considerations for consistency, responsible reporting, and privacy in an analytics workflow.

---

## Appendix A — Original Worked Narrative and Chart-Choice Exercises
# Worked Narrative Report

## Decision Rule
A category is eligible for an automatic flagged-category narrative only when `abs(mom_pct) > 8.0%` and `is_flagged()` returns `"flagged"`. If `abs(mom_pct) < 8.0%`, the category is `"not_flagged"` and no flagged narrative is generated; if `abs(mom_pct) == 8.0%`, the result is `"escalate_exact_boundary"` and must be sent for human review.

## May — Ethnic Wear

### Context
Ethnic Wear revenue is being compared between April and May.

### Insight
Ethnic Wear revenue increased from INR 104520.77 in April to INR 185107.61 in May, a 77.1% month-on-month increase. The category is flagged because the MoM change exceeds the defined threshold.

### Implication
The increase may be associated with stronger customer demand, higher product availability, or successful promotional activity, but the revenue data alone does not establish the cause. The regional manager should check inventory availability, order trends, and relevant sales or campaign records for Ethnic Wear between April and May to identify the factors associated with the increase.

---

## June — Ethnic Wear

### Context
Ethnic Wear revenue is being compared between May and June.

### Insight
Ethnic Wear revenue decreased from INR 185107.61 in May to INR 76371.53 in June, a -58.74% month-on-month change. The category is flagged because the absolute MoM change exceeds the defined threshold.

### Implication
The decline may be associated with reduced customer demand, lower product availability, or weaker promotional activity, but the revenue data alone does not establish the cause. The regional manager should check inventory availability, order trends, and relevant sales or campaign records for Ethnic Wear between May and June to identify the factors associated with the decline.

---

# Refinement Checklist

### 1. Specificity — PASS
The narratives use the correct category, months, revenue figures, and MoM percentages from the verified uploaded data(Part1/2 data).

### 2. Audience Fit — PASS
The narratives focus on the business change and practical next steps that are relevant to a regional manager rather than describing technical implementation details.

### 3. Completeness — PASS
Both narratives contain all three required sections: Context, Insight, and Implication.

### 4. Actionability — PASS
Each implication gives concrete checks for the regional manager, including inventory availability and relevant sales or campaign records, rather than using a vague instruction such as "look into this."


## Chart-Choice Justification

### 1. Monthly Revenue Trend

**Visual selected:** Line chart

A line chart was selected to display monthly revenue across April, May, and June. It supports the identification of changes in revenue over time. The chart uses a single revenue series, so a legend is unnecessary.

### 2. Orders by Category

**Visual selected:** Donut chart

A donut chart was selected to represent the distribution of orders across the five product categories. It shows the part-to-whole relationship between each category's order count and the total number of orders. The total order count is displayed in the centre to provide a summary.

### 3. Revenue by Category

**Visual selected:** Horizontal bar chart

A horizontal bar chart was selected to compare revenue across product categories. Sorting the categories in descending order helps identify the highest revenue-generating categories quickly.

### 4. Revenue by Region

**Visual selected:** Horizontal bar chart

A horizontal bar chart was selected to compare revenue across North, South, East, and West. Direct region labels and descending order support clear comparison between regions.

The chart choices prioritise readability, comparison, and the ability to communicate business performance without unnecessary visual complexity.


## Masking Policy

### Top-Reseller Narrative

The Part 1 HAVING query identified five top resellers based on total revenue. The external-facing narrative masks each reseller using its region and approved alias rather than exposing the raw reseller name.

- **West region — ALIAS-19:** total revenue of INR 75295.09.
- **West region — ALIAS-22:** total revenue of INR 73882.33.
- **South region — ALIAS-12:** total revenue of INR 69936.46.
- **North region — ALIAS-06:** total revenue of INR 64238.97.
- **North region — ALIAS-05:** total revenue of INR 61825.02.

The regional team can use these masked identifiers to review the corresponding reseller performance while keeping raw reseller names out of any external-facing summary.

### Leak Check

The final narrative is checked against the complete list of raw reseller names using `assert_no_raw_names_leak()`.

Expected result:**True**
