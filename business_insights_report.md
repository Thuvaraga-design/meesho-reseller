# Meesho Reseller Sales Performance
## Business Insights & Root Cause Analysis

### 1. Executive Summary

This analysis examines reseller sales performance across categories, regions and monthly periods using a simulated dataset of 900 orders across 24 resellers. SQL analysis and a Power BI dashboard were used to evaluate revenue trends, identify category and regional patterns, and investigate the drivers of Ethnic Wear revenue growth.

May recorded the highest revenue across the April–June period. Ethnic Wear emerged as a notable growth category from April to May, with further analysis revealing a concentration of its growth within the West region and a small number of resellers.

### 2. Key Findings

- **Monthly Performance:** May recorded the highest revenue across the April–June period.
- **Category Contribution:** Ethnic Wear contributed 24.92% of April's total revenue.
- **Category Growth:** Ethnic Wear revenue increased by 77.10% from April to May, followed by a 58.74% decline from May to June.
- **Regional Performance:** North recorded the highest overall revenue, followed closely by West and South. East recorded the lowest revenue.
- **Growth Concentration:** West contributed 31.93% of the total Ethnic Wear revenue increase between April and May.

#### Ethnic Wear Revenue Trend

![Ethnic Wear Revenue Trend](ethnic_wear_trend.png)

Ethnic Wear revenue peaked in May at ₹1,85,107.61, following a 77.10% increase from April. Revenue subsequently declined by 58.74% in June, highlighting the need to investigate the factors associated with the sharp month-to-month variation.

#### Regional Contribution to Ethnic Wear Revenue Growth

![West Growth Contribution](west_growth_contribution.png)

The West region contributed 31.93% of the total Ethnic Wear revenue increase between April and May. The remaining regions collectively contributed 68.07%. This highlights the West region as a significant contributor to the category's growth during this period.

#### Reseller Contribution to West's Revenue Increase

![Reseller Contribution](reseller_contribution.png)

RS019 and RS022 collectively contributed 58.66% of West's Ethnic Wear revenue increase between April and May. This concentration indicates that a small number of resellers accounted for a substantial share of the observed regional growth, warranting further investigation into their sales activity and product mix.

### 3. Root Cause Analysis

#### 3.1 West Region — Ethnic Wear

The West region experienced a 105.27% increase in Ethnic Wear revenue between April and May. This increase was accompanied by a 78.57% rise in order volume and a 14.95% increase in average revenue per order.

These patterns suggest that the revenue increase reflected both greater order activity and a higher average revenue per order during the period.

#### 3.2 Reseller-Level Contribution

Two resellers, RS019 and RS022, contributed 58.66% of the West region's Ethnic Wear revenue increase.

RS019 recorded a 311.75% revenue increase. Product-level analysis further showed that its top three products accounted for 81.92% of its May revenue.

### 4. Business Implications & Investigation Priorities

Based on the observed patterns, the following areas may warrant further investigation:

- **Reseller performance:** Review the sales activity and product mix of RS019 and RS022.
- **Product concentration:** Examine RS019's reliance on its top three products and assess the concentration of revenue.
- **Regional performance:** Investigate the factors associated with increased Ethnic Wear revenue in the West region.
- **Category monitoring:** Monitor Ethnic Wear performance following the May–June revenue decline.
- **Regional comparison:** Explore differences in category mix, reseller activity and order trends across regions.

### 5. Analytical Limitations

- The dataset is simulated and does not represent verified real-world reseller operations.
- The analysis identifies observed patterns and associations rather than establishing causation.
- The business implications are suggested investigation priorities and have not been validated through implementation.
- The analysis covers only the April–June period.
- Revenue figures include returned, cancelled and pending orders (gross order value).