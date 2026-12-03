WITH baseline AS
(
    SELECT
        sku_id,
        COUNT(*) AS clean_weeks,
        AVG(units_sold) AS baseline_units
    FROM weekly_sales
    WHERE week_no BETWEEN 77 AND 88
      AND stockout_days = 0
    GROUP BY sku_id
),

pre_festive AS
(
    SELECT
        sku_id,
        AVG(units_sold) AS pre_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
      AND stockout_days = 0
    GROUP BY sku_id
),

festive AS
(
    SELECT
        sku_id,
        AVG(units_sold) AS fest_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
      AND stockout_days = 0
    GROUP BY sku_id
),

sku_uplift AS
(
    SELECT
        p.sku_id,
        f.fest_avg / p.pre_avg AS uplift
    FROM pre_festive p
    JOIN festive f
        ON p.sku_id = f.sku_id
),

category_uplift AS
(
    SELECT
        s.category,
        AVG(u.uplift) AS category_uplift
    FROM sku_uplift u
    JOIN skus s
        ON u.sku_id = s.sku_id
    GROUP BY s.category
)

SELECT
    s.sku_id,
    s.sku_name,
    s.category,
    b.clean_weeks,
    ROUND(b.baseline_units,2) AS baseline_units,
    ROUND(c.category_uplift,4) AS category_uplift,

    ROUND(
        b.baseline_units * c.category_uplift,
        0
    ) AS planned_weekly_units,

    co.committed_weekly_units

FROM baseline b
JOIN skus s
    ON b.sku_id = s.sku_id
JOIN category_uplift c
    ON s.category = c.category
JOIN committed_orders co
    ON b.sku_id = co.sku_id

ORDER BY s.sku_id;




------focus_weeks.csv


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
),

focus_list AS
(
    SELECT sku_id
    FROM ranked_skus
    WHERE rn <= 2
)

SELECT
    w.week_no,
    w.sku_id,
    s.sku_name,
    s.category,
    w.units_sold
FROM weekly_sales w
JOIN skus s
    ON w.sku_id = s.sku_id
JOIN focus_list f
    ON w.sku_id = f.sku_id
WHERE w.week_no BETWEEN 77 AND 88
  AND w.stockout_days = 0
ORDER BY
    w.sku_id,
    w.week_no;



-- Task 6(c): Category Uplift Using All Weeks (Including Stock-Out Weeks)

WITH pre_festive AS
(
    SELECT
        sku_id,
        AVG(units_sold) AS pre_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
    GROUP BY sku_id
),

festive AS
(
    SELECT
        sku_id,
        AVG(units_sold) AS fest_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
    GROUP BY sku_id
),

sku_uplift AS
(
    SELECT
        p.sku_id,
        fest_avg / pre_avg AS uplift
    FROM pre_festive p
    JOIN festive f
        ON p.sku_id = f.sku_id
)

SELECT
    s.category,
    ROUND(AVG(u.uplift),4) AS category_uplift_all_weeks
FROM sku_uplift u
JOIN skus s
    ON u.sku_id = s.sku_id
GROUP BY s.category
ORDER BY s.category;