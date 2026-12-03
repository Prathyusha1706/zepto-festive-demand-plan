SELECT COUNT(*) AS skus_count
FROM skus;

SELECT COUNT(*) AS calendar_count
FROM calendar_weeks;

SELECT COUNT(*) AS sales_count
FROM weekly_sales;

SELECT COUNT(*) AS committed_count
FROM committed_orders;

SELECT season,
       COUNT(*) AS weeks
FROM calendar_weeks
GROUP BY season;