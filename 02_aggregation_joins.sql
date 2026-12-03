-- Task 4(a)

SELECT
    s.category,
    SUM(w.units_sold) AS total_units,
    SUM(w.stockout_days) AS total_stockout_days
FROM weekly_sales w
INNER JOIN skus s
    ON w.sku_id = s.sku_id
GROUP BY s.category
HAVING SUM(w.units_sold) > 300000
ORDER BY total_units DESC;


-- Task 4(b)

SELECT
    s.sku_id,
    s.sku_name,
    COUNT(w.week_no) AS sku_weeks
FROM skus s
LEFT JOIN weekly_sales w
    ON s.sku_id = w.sku_id
GROUP BY
    s.sku_id,
    s.sku_name
ORDER BY sku_weeks ASC;


-- Task 4(c)

WITH total_rows AS
(
    SELECT
        c.season,
        COUNT(*) AS total_rows
    FROM weekly_sales w
    JOIN calendar_weeks c
        ON w.week_no = c.week_no
    GROUP BY c.season
),
stockout_rows AS
(
    SELECT
        c.season,
        COUNT(*) AS affected
    FROM weekly_sales w
    JOIN calendar_weeks c
        ON w.week_no = c.week_no
    WHERE w.stockout_days > 0
    GROUP BY c.season
)

SELECT
    t.season,
    t.total_rows,
    s.affected,
    ROUND(
        s.affected * 100.0 / t.total_rows,
        2
    ) AS incidence_pct
FROM total_rows t
JOIN stockout_rows s
    ON t.season = s.season;