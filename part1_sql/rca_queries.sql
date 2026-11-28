-- RCA 1: Regional revenue comparison for Ethnic Wear (April vs May)

SELECT
    r.region,
    SUM(CASE WHEN o.month = 'April'
        THEN o.quantity * o.unit_price ELSE 0 END) AS april_revenue,
    SUM(CASE WHEN o.month = 'May'
        THEN o.quantity * o.unit_price ELSE 0 END) AS may_revenue
FROM orders o
INNER JOIN resellers r
    ON o.reseller_id = r.reseller_id
WHERE o.category = 'Ethnic Wear'
  AND o.month IN ('April', 'May')
GROUP BY r.region
ORDER BY may_revenue DESC;

-- RCA 2: West region order volume and average revenue per order

SELECT
    o.month,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(o.quantity * o.unit_price) AS total_revenue,
    ROUND(
        SUM(o.quantity * o.unit_price) /
        COUNT(DISTINCT o.order_id), 2
    ) AS avg_revenue_per_order
FROM orders o
INNER JOIN resellers r
    ON o.reseller_id = r.reseller_id
WHERE o.category = 'Ethnic Wear'
  AND r.region = 'West'
  AND o.month IN ('April', 'May')
GROUP BY o.month
ORDER BY CASE
    WHEN o.month = 'April' THEN 1
    WHEN o.month = 'May' THEN 2
END;

-- RCA 3: Reseller-level revenue comparison in West

SELECT
    o.reseller_id,
    SUM(CASE WHEN o.month = 'April'
        THEN o.quantity * o.unit_price ELSE 0 END) AS april_revenue,
    SUM(CASE WHEN o.month = 'May'
        THEN o.quantity * o.unit_price ELSE 0 END) AS may_revenue
FROM orders o
INNER JOIN resellers r
    ON o.reseller_id = r.reseller_id
WHERE o.category = 'Ethnic Wear'
  AND r.region = 'West'
  AND o.month IN ('April', 'May')
GROUP BY o.reseller_id
ORDER BY may_revenue DESC;

-- RCA 4: Performance drill-down for RS019 and RS022

SELECT
    o.reseller_id,
    o.month,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(o.quantity) AS total_quantity,
    SUM(o.quantity * o.unit_price) AS total_revenue,
    ROUND(
        SUM(o.quantity * o.unit_price) /
        COUNT(DISTINCT o.order_id), 2
    ) AS avg_revenue_per_order,
    ROUND(
        SUM(o.quantity * o.unit_price) /
        SUM(o.quantity), 2
    ) AS avg_unit_revenue
FROM orders o
INNER JOIN resellers r
    ON o.reseller_id = r.reseller_id
WHERE o.category = 'Ethnic Wear'
  AND r.region = 'West'
  AND o.reseller_id IN ('RS019', 'RS022')
  AND o.month IN ('April', 'May')
GROUP BY o.reseller_id, o.month
ORDER BY o.reseller_id,
    CASE
        WHEN o.month = 'April' THEN 1
        WHEN o.month = 'May' THEN 2
    END;

-- RCA 5: Product-level revenue analysis for RS019

SELECT
    o.product_name,
    o.month,
    SUM(o.quantity) AS total_quantity,
    SUM(o.quantity * o.unit_price) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS order_count
FROM orders o
INNER JOIN resellers r
    ON o.reseller_id = r.reseller_id
WHERE o.category = 'Ethnic Wear'
  AND r.region = 'West'
  AND o.reseller_id = 'RS019'
  AND o.month IN ('April', 'May')
GROUP BY
    o.product_name,
    o.month
ORDER BY
    o.product_name,
    CASE
        WHEN o.month = 'April' THEN 1
        WHEN o.month = 'May' THEN 2
    END;