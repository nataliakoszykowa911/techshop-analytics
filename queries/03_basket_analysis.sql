-- ZADANIE 3: Analiza Koszyka per kategoria produktu
-- Przychód, udział % i ranking kategorii

WITH category_order_items AS (
    SELECT
        p.category,
        oi.order_id,
        oi.quantity,
        oi.quantity * oi.unit_price AS item_revenue
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    INNER JOIN products p ON oi.product_id = p.product_id
    WHERE o.status = 'completed'
),
category_per_order AS (
    SELECT
        category,
        order_id,
        SUM(quantity)           AS items_in_category,
        SUM(item_revenue)       AS category_revenue_in_order
    FROM category_order_items
    GROUP BY category, order_id
),
category_stats AS (
    SELECT
        category,
        ROUND(AVG(items_in_category), 2)              AS avg_items_per_order,
        ROUND(AVG(category_revenue_in_order), 2)    AS avg_order_value,
        SUM(category_revenue_in_order)              AS total_revenue
    FROM category_per_order
    GROUP BY category
),
total_revenue AS (
    SELECT SUM(total_revenue) AS grand_total
    FROM category_stats
)
SELECT
    cs.category,
    cs.avg_items_per_order,
    cs.avg_order_value,
    cs.total_revenue,
    ROUND((cs.total_revenue / tr.grand_total) * 100, 2) AS revenue_share_pct,
    RANK() OVER (ORDER BY cs.total_revenue DESC)        AS category_rank
FROM category_stats cs
CROSS JOIN total_revenue tr
ORDER BY category_rank;
