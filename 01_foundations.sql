-- (a) WHERE

SELECT *
FROM skus
WHERE category = 'Pooja & Decor';


-- (b) DISTINCT

SELECT DISTINCT category
FROM skus;


-- (c) ORDER BY + LIMIT

SELECT *
FROM skus
ORDER BY unit_price_inr DESC
LIMIT 3;


-- (d) IN

SELECT *
FROM skus
WHERE category IN
('Sweets & Mithai', 'Pooja & Decor');


-- (e) BETWEEN

SELECT *
FROM skus
WHERE unit_price_inr BETWEEN 100 AND 300;


-- (f) LIKE

SELECT *
FROM skus
WHERE sku_name LIKE '%Box%';


-- (g) IS NULL

SELECT *
FROM skus
WHERE lead_time_days IS NULL;


-- (h) Alias + ROUND

SELECT
    sku_name,
    unit_price_inr,
    ROUND(unit_price_inr * 0.18, 2) AS tax_amount
FROM skus;