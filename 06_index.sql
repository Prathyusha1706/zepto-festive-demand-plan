-- Task 8: Index Demonstration

-- Before creating index
-- Run this query first and replace the comment below
-- with the actual output you get.

-- Before Index Output:
-- SCAN weekly_sales

EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 13;


-- Create Index

CREATE INDEX idx_ws_sku
ON weekly_sales(sku_id);


-- After creating index
-- Run the query again and replace the comment below
-- with the actual output you get.

-- After Index Output:
-- SEARCH weekly_sales USING INDEX idx_ws_sku (sku_id=?)

EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 13;


-- Why sku_id suits an index:
-- sku_id is frequently used in filtering and joins.
-- Without an index, SQLite scans the entire weekly_sales table.
-- With an index, SQLite can directly locate matching rows,
-- reducing the amount of data scanned and improving query performance.
