-- Check 1: Row counts and unique order IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM orders;

-- Check 2: Duplicate order IDs (no rows returned = no duplicates)
SELECT order_id, COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Check 3: Missing values in key columns
SELECT
    SUM(order_id IS NULL)    AS null_order_id,
    SUM(reseller_id IS NULL) AS null_reseller_id,
    SUM(category IS NULL)    AS null_category,
    SUM(month IS NULL)       AS null_month,
    SUM(quantity IS NULL)    AS null_quantity,
    SUM(unit_price IS NULL)  AS null_unit_price,
    SUM(status IS NULL)      AS null_status
FROM orders;

-- Check 4: Invalid quantity or price (zero or negative)
SELECT COUNT(*) AS invalid_rows
FROM orders
WHERE quantity <= 0 OR unit_price <= 0;

-- Check 5: Orders whose reseller does not exist in resellers
SELECT COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN resellers r ON o.reseller_id = r.reseller_id
WHERE r.reseller_id IS NULL;

-- Check 6: Resellers with no orders
SELECT r.reseller_id, r.reseller_name, r.region
FROM resellers r
LEFT JOIN orders o ON r.reseller_id = o.reseller_id
WHERE o.order_id IS NULL;

-- Check 7: Order status distribution and revenue by status
SELECT
    status,
    COUNT(*) AS orders,
    ROUND(SUM(quantity * unit_price), 2) AS revenue,
    ROUND(SUM(quantity * unit_price) * 100.0
          / (SELECT SUM(quantity * unit_price) FROM orders), 2) AS revenue_pct
FROM orders
GROUP BY status
ORDER BY revenue DESC;