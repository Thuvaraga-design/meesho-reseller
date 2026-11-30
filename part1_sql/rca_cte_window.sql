-- Query 1: Regional contribution to Ethnic Wear growth (April to May)
WITH regional AS (
    SELECT
        r.region,
        SUM(CASE WHEN o.month = 'April' THEN o.quantity * o.unit_price ELSE 0 END) AS april_revenue,
        SUM(CASE WHEN o.month = 'May'   THEN o.quantity * o.unit_price ELSE 0 END) AS may_revenue
    FROM orders o
    INNER JOIN resellers r ON o.reseller_id = r.reseller_id
    WHERE o.category = 'Ethnic Wear'
      AND o.month IN ('April', 'May')
    GROUP BY r.region
)
SELECT
    region,
    ROUND(may_revenue - april_revenue, 2) AS revenue_increase,
    ROUND((may_revenue - april_revenue) * 100.0 / april_revenue, 2) AS growth_pct,
    ROUND((may_revenue - april_revenue) * 100.0
          / SUM(may_revenue - april_revenue) OVER (), 2) AS contribution_pct
FROM regional
ORDER BY revenue_increase DESC;

-- Query 2: Reseller contribution to West's Ethnic Wear increase
WITH west_resellers AS (
    SELECT
        o.reseller_id,
        SUM(CASE WHEN o.month = 'April' THEN o.quantity * o.unit_price ELSE 0 END) AS april_revenue,
        SUM(CASE WHEN o.month = 'May'   THEN o.quantity * o.unit_price ELSE 0 END) AS may_revenue
    FROM orders o
    INNER JOIN resellers r ON o.reseller_id = r.reseller_id
    WHERE o.category = 'Ethnic Wear'
      AND r.region = 'West'
      AND o.month IN ('April', 'May')
    GROUP BY o.reseller_id
)
SELECT
    reseller_id,
    ROUND(may_revenue - april_revenue, 2) AS revenue_increase,
    ROUND((may_revenue - april_revenue) * 100.0
          / SUM(may_revenue - april_revenue) OVER (), 2) AS contribution_pct,
    RANK() OVER (ORDER BY (may_revenue - april_revenue) DESC) AS increase_rank
FROM west_resellers
ORDER BY increase_rank;

-- Query 3: Month-on-month revenue change
WITH monthly AS (
    SELECT
        month,
        CASE month WHEN 'April' THEN 1 WHEN 'May' THEN 2 WHEN 'June' THEN 3 END AS month_no,
        SUM(quantity * unit_price) AS revenue
    FROM orders
    GROUP BY month
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY month_no)) * 100.0
          / LAG(revenue) OVER (ORDER BY month_no), 2) AS mom_change_pct
FROM monthly
ORDER BY month_no;

--Sensitivity check: Delivered orders only.
WITH regional AS (
    SELECT
        r.region,
        SUM(CASE WHEN o.month = 'April' THEN o.quantity * o.unit_price ELSE 0 END) AS april_revenue,
        SUM(CASE WHEN o.month = 'May'   THEN o.quantity * o.unit_price ELSE 0 END) AS may_revenue
    FROM orders o
    INNER JOIN resellers r ON o.reseller_id = r.reseller_id
    WHERE o.category = 'Ethnic Wear' AND o.status = 'Delivered'
      AND o.month IN ('April', 'May')
    GROUP BY r.region
)
SELECT
    region,
    ROUND(may_revenue - april_revenue, 2) AS revenue_increase,
    ROUND((may_revenue - april_revenue) * 100.0 / april_revenue, 2) AS growth_pct,
    ROUND((may_revenue - april_revenue) * 100.0
          / SUM(may_revenue - april_revenue) OVER (), 2) AS contribution_pct
FROM regional
ORDER BY revenue_increase DESC;

-- Query 5: Sensitivity check, West resellers (Delivered orders only).
WITH west_resellers AS (
    SELECT
        o.reseller_id,
        SUM(CASE WHEN o.month = 'April' THEN o.quantity * o.unit_price ELSE 0 END) AS april_revenue,
        SUM(CASE WHEN o.month = 'May'   THEN o.quantity * o.unit_price ELSE 0 END) AS may_revenue
    FROM orders o
    INNER JOIN resellers r ON o.reseller_id = r.reseller_id
    WHERE o.category = 'Ethnic Wear'
      AND r.region = 'West'
      AND o.month IN ('April', 'May') AND o.status = 'Delivered'
    GROUP BY o.reseller_id
)
SELECT
    reseller_id,
    ROUND(may_revenue - april_revenue, 2) AS revenue_increase,
    ROUND((may_revenue - april_revenue) * 100.0
          / SUM(may_revenue - april_revenue) OVER (), 2) AS contribution_pct,
    RANK() OVER (ORDER BY (may_revenue - april_revenue) DESC) AS increase_rank
FROM west_resellers
ORDER BY increase_rank;
