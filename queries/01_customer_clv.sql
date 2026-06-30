-- ZADANIE 1: Customer Lifetime Value (CLV)
-- Top-10 klientów wg łącznej wartości zamówień (tylko completed)

WITH customer_orders AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS full_name,
        c.country,
        COUNT(o.order_id)                    AS total_orders,
        SUM(o.total_amount)                  AS clv,
        MIN(o.ordered_at::date)              AS first_order_date,
        MAX(o.ordered_at::date)              AS last_order_date
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.status = 'completed'
    GROUP BY c.customer_id, c.first_name, c.last_name, c.country
    HAVING COUNT(o.order_id) >= 1
),
customer_metrics AS (
    SELECT
        customer_id,
        full_name,
        country,
        total_orders,
        clv,
        ROUND(clv / total_orders, 2)         AS avg_order_value,
        first_order_date,
        last_order_date,
        last_order_date - first_order_date   AS days_active
    FROM customer_orders
)
SELECT
    customer_id,
    full_name,
    country,
    total_orders,
    clv,
    avg_order_value,
    first_order_date,
    last_order_date,
    days_active,
    RANK() OVER (ORDER BY clv DESC) AS clv_rank
FROM customer_metrics
ORDER BY clv_rank ASC
LIMIT 10;
