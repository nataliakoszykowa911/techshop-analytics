-- ZADANIE 4: Produkty "At Risk"
-- Produkty ze spadkiem przychodu >30% vs poprzedni kwartał

WITH quarterly_product_revenue AS (
    SELECT
        p.product_id,
        p.name,
        p.category,
        DATE_TRUNC('quarter', o.ordered_at) AS quarter,
        SUM(oi.quantity * oi.unit_price)    AS revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    INNER JOIN products p ON oi.product_id = p.product_id
    WHERE o.status = 'completed'
    GROUP BY p.product_id, p.name, p.category, DATE_TRUNC('quarter', o.ordered_at)
),
recent_quarters AS (
    SELECT quarter
    FROM (
        SELECT DISTINCT quarter
        FROM quarterly_product_revenue
        ORDER BY quarter DESC
        LIMIT 2
    ) q
),
current_q AS (
    SELECT MAX(quarter) AS quarter FROM recent_quarters
),
prev_q AS (
    SELECT MIN(quarter) AS quarter FROM recent_quarters
),
product_comparison AS (
    SELECT
        qpr.product_id,
        qpr.name,
        qpr.category,
        COALESCE(cq.revenue, 0) AS current_q_revenue,
        COALESCE(pq.revenue, 0)   AS prev_q_revenue
    FROM (
        SELECT DISTINCT product_id, name, category
        FROM quarterly_product_revenue
    ) qpr
    LEFT JOIN quarterly_product_revenue cq
        ON qpr.product_id = cq.product_id
        AND cq.quarter = (SELECT quarter FROM current_q)
    LEFT JOIN quarterly_product_revenue pq
        ON qpr.product_id = pq.product_id
        AND pq.quarter = (SELECT quarter FROM prev_q)
),
with_decline AS (
    SELECT
        product_id,
        name,
        category,
        current_q_revenue,
        prev_q_revenue,
        ROUND(
            ((current_q_revenue - prev_q_revenue) / NULLIF(prev_q_revenue, 0)) * 100,
            1
        ) AS decline_pct
    FROM product_comparison
    WHERE prev_q_revenue > 0
)
SELECT
    product_id,
    name,
    category,
    current_q_revenue,
    prev_q_revenue,
    decline_pct,
    CASE
        WHEN decline_pct < -50 THEN 'URGENT: >50% decline'
        ELSE 'WARNING: 30–50% decline'
    END AS recommendation
FROM with_decline
WHERE decline_pct < -30
ORDER BY decline_pct ASC;
