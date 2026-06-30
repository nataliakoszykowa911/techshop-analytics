-- ZADANIE 2: Miesięczny Trend Przychodów z wzrostem MoM
-- Trend przychodów, liczba zamówień i średnia krocząca 3-miesięczna

WITH monthly_revenue AS (
    SELECT
        TO_CHAR(DATE_TRUNC('month', ordered_at), 'YYYY-MM') AS month,
        DATE_TRUNC('month', ordered_at)                     AS month_date,
        ROUND(SUM(total_amount), 2)                         AS revenue,
        COUNT(order_id)                                     AS orders_count,
        COUNT(DISTINCT customer_id)                         AS unique_customers
    FROM orders
    WHERE status = 'completed'
    GROUP BY DATE_TRUNC('month', ordered_at)
),
growth AS (
    SELECT
        month,
        month_date,
        revenue,
        orders_count,
        unique_customers,
        ROUND(revenue / NULLIF(orders_count, 0), 2)         AS avg_order_value,
        LAG(revenue) OVER (ORDER BY month_date)             AS prev_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    orders_count,
    unique_customers,
    avg_order_value,
    ROUND(
        ((revenue - prev_revenue) / NULLIF(prev_revenue, 0)) * 100,
        2
    )                                                       AS mom_growth_pct,
    ROUND(
        AVG(revenue) OVER (
            ORDER BY month_date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    )                                                       AS revenue_3m_avg
FROM growth
ORDER BY month;
