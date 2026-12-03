WITH baseline AS
(
    SELECT
        sku_id,
        AVG(units_sold) AS baseline
    FROM weekly_sales
    WHERE week_no BETWEEN 73 AND 84
      AND stockout_days = 0
    GROUP BY sku_id
),

actual AS
(
    SELECT
        sku_id,
        AVG(units_sold) AS actual
    FROM weekly_sales
    WHERE week_no BETWEEN 85 AND 88
    GROUP BY sku_id
),

comparison AS
(
    SELECT
        b.sku_id,
        s.category,
        ((a.actual - b.baseline) * 100.0 / b.baseline) AS gap_pct
    FROM baseline b
    JOIN actual a
        ON b.sku_id = a.sku_id
    JOIN skus s
        ON b.sku_id = s.sku_id
)

SELECT
    category,
    COUNT(*) AS num_skus,
    ROUND(AVG(gap_pct), 2) AS avg_gap_pct
FROM comparison
GROUP BY category
ORDER BY category;