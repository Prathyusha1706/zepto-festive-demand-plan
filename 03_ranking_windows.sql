-- Task 5(a) Focus List

WITH ranked_skus AS
(
    SELECT
        s.category,
        s.sku_id,
        s.sku_name,
        SUM(w.units_sold) AS total_units,

        ROW_NUMBER() OVER
        (
            PARTITION BY s.category
            ORDER BY SUM(w.units_sold) DESC
        ) AS rn

    FROM weekly_sales w
    JOIN skus s
        ON w.sku_id = s.sku_id

    WHERE w.week_no BETWEEN 37 AND 40

    GROUP BY
        s.category,
        s.sku_id,
        s.sku_name
)

SELECT *
FROM ranked_skus
WHERE rn <= 2
ORDER BY category, rn;

WITH weekly_totals AS
(
    SELECT
        w.week_no,
        SUM(w.units_sold) AS units
    FROM weekly_sales w
    JOIN skus s
        ON w.sku_id = s.sku_id
    WHERE s.category = 'Sweets & Mithai'
      AND w.week_no BETWEEN 33 AND 40
    GROUP BY w.week_no
)

SELECT
    week_no,
    units,
    SUM(units) OVER (
        ORDER BY week_no
    ) AS running_units
FROM weekly_totals;