-- ZADANIE 5: Segmentacja RFM
-- Część A: indywidualna tabela RFM per klient
-- Część B: podsumowanie segmentów

-- ============================================================
-- CZĘŚĆ A — Indywidualna tabela RFM
-- ============================================================
WITH rfm_base AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS full_name,
        MAX(o.ordered_at::date)            AS last_order_date,
        COUNT(o.order_id)                  AS frequency,
        SUM(o.total_amount)                AS monetary
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.status = 'completed'
    GROUP BY c.customer_id, c.first_name, c.last_name
),
rfm_scores AS (
    SELECT
        customer_id,
        full_name,
        last_order_date,
        frequency,
        monetary,
        NTILE(5) OVER (ORDER BY last_order_date DESC) AS recency_score,
        NTILE(5) OVER (ORDER BY frequency DESC)       AS frequency_score,
        NTILE(5) OVER (ORDER BY monetary DESC)      AS monetary_score
    FROM rfm_base
),
rfm_segments AS (
    SELECT
        customer_id,
        full_name,
        last_order_date,
        frequency,
        monetary,
        recency_score,
        frequency_score,
        monetary_score,
        recency_score + frequency_score + monetary_score AS rfm_total,
        CASE
            WHEN recency_score >= 4 AND frequency_score >= 4 AND monetary_score >= 4
                THEN 'Champions'
            WHEN frequency_score >= 4 AND monetary_score >= 4
                THEN 'Loyal Customers'
            WHEN recency_score >= 4 AND frequency_score <= 3
                THEN 'Potential Loyalists'
            WHEN recency_score <= 2 AND frequency_score >= 3
                THEN 'At Risk'
            ELSE 'Lost'
        END AS segment
    FROM rfm_scores
)
SELECT
    customer_id,
    full_name,
    last_order_date,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score,
    rfm_total,
    segment
FROM rfm_segments
ORDER BY rfm_total DESC, monetary DESC;


-- ============================================================
-- CZĘŚĆ B — Podsumowanie segmentów
-- ============================================================
WITH rfm_base AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS full_name,
        MAX(o.ordered_at::date)            AS last_order_date,
        COUNT(o.order_id)                  AS frequency,
        SUM(o.total_amount)                AS monetary
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.status = 'completed'
    GROUP BY c.customer_id, c.first_name, c.last_name
),
rfm_scores AS (
    SELECT
        customer_id,
        full_name,
        last_order_date,
        frequency,
        monetary,
        NTILE(5) OVER (ORDER BY last_order_date DESC) AS recency_score,
        NTILE(5) OVER (ORDER BY frequency DESC)       AS frequency_score,
        NTILE(5) OVER (ORDER BY monetary DESC)      AS monetary_score
    FROM rfm_base
),
rfm_results AS (
    SELECT
        customer_id,
        full_name,
        last_order_date,
        frequency,
        monetary,
        recency_score,
        frequency_score,
        monetary_score,
        recency_score + frequency_score + monetary_score AS rfm_total,
        CASE
            WHEN recency_score >= 4 AND frequency_score >= 4 AND monetary_score >= 4
                THEN 'Champions'
            WHEN frequency_score >= 4 AND monetary_score >= 4
                THEN 'Loyal Customers'
            WHEN recency_score >= 4 AND frequency_score <= 3
                THEN 'Potential Loyalists'
            WHEN recency_score <= 2 AND frequency_score >= 3
                THEN 'At Risk'
            ELSE 'Lost'
        END AS segment
    FROM rfm_scores
)
SELECT
    segment,
    COUNT(*)                     AS customers_count,
    ROUND(AVG(monetary), 2)      AS avg_clv,
    ROUND(AVG(frequency), 1)     AS avg_orders,
    ROUND(SUM(monetary), 2)      AS total_revenue
FROM rfm_results
GROUP BY segment
ORDER BY avg_clv DESC;
