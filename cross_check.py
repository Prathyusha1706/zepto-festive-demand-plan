import sqlite3

def fetch_rows(sql):
    conn = sqlite3.connect("zepto_festive.db")
    conn.row_factory = sqlite3.Row
    rows = [dict(r) for r in conn.execute(sql).fetchall()]
    conn.close()
    return rows

# ---- write your code below this line ----

rows = fetch_rows("""
SELECT
    w.week_no,
    w.sku_id,
    s.category,
    w.units_sold,
    w.stockout_days,
    c.season
FROM weekly_sales w
JOIN skus s
    ON w.sku_id = s.sku_id
JOIN calendar_weeks c
    ON w.week_no = c.week_no
""")

def clean_values(rows, sku_id, first_week, last_week):
    values = []

    for r in rows:
        if (
            r["sku_id"] == sku_id
            and first_week <= r["week_no"] <= last_week
            and r["stockout_days"] == 0
        ):
            values.append(r["units_sold"])

    return values


def mean_of(values):
    return sum(values) / len(values)


sku_ids = set()
sku_category = {}

for r in rows:
    sku_ids.add(r["sku_id"])
    sku_category[r["sku_id"]] = r["category"]

failures = 0
lines = []

# ------------------------------------------------------------------
# Baseline Cross Check
# ------------------------------------------------------------------

sql_baselines = fetch_rows("""
SELECT
    sku_id,
    ROUND(AVG(units_sold), 2) AS b
FROM weekly_sales
WHERE week_no BETWEEN 77 AND 88
  AND stockout_days = 0
GROUP BY sku_id
""")

sql_baseline_dict = {}

for r in sql_baselines:
    sql_baseline_dict[r["sku_id"]] = r["b"]

for sku_id in sorted(sku_ids):

    values = clean_values(rows, sku_id, 77, 88)

    py_baseline = round(mean_of(values), 2)
    sql_baseline = round(sql_baseline_dict[sku_id], 2)

    status = "OK"

    if py_baseline != sql_baseline:
        status = "MISMATCH"
        failures += 1

    lines.append(
        f"SKU {sku_id} | clean weeks {len(values)} | baseline {py_baseline:.2f} | SQL {sql_baseline:.2f} | {status}"
    )

# ------------------------------------------------------------------
# Stock-Out Incidence Cross Check
# ------------------------------------------------------------------

season_counts = {}

for r in rows:

    season = r["season"]

    if season not in season_counts:
        season_counts[season] = {
            "total": 0,
            "affected": 0
        }

    season_counts[season]["total"] += 1

    if r["stockout_days"] > 0:
        season_counts[season]["affected"] += 1

expected_incidence = {
    "Festive": 22.50,
    "Regular": 6.01
}

for season in sorted(season_counts):

    total = season_counts[season]["total"]
    affected = season_counts[season]["affected"]

    pct = round(affected * 100.0 / total, 2)

    if pct != expected_incidence[season]:
        failures += 1

    lines.append(
        f"{season} | stock-out incidence {pct}%"
    )

# ------------------------------------------------------------------
# Category Uplift Cross Check
# ------------------------------------------------------------------

uplifts = {}

for sku_id in sku_ids:

    pre = clean_values(rows, sku_id, 25, 36)
    fest = clean_values(rows, sku_id, 37, 40)

    if len(pre) > 0 and len(fest) > 0:

        uplift = mean_of(fest) / mean_of(pre)

        category = sku_category[sku_id]

        if category not in uplifts:
            uplifts[category] = []

        uplifts[category].append(uplift)

sql_uplift_rows = fetch_rows("""
WITH bp AS (
    SELECT
        sku_id,
        AVG(units_sold) AS a
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
      AND stockout_days = 0
    GROUP BY sku_id
),
fp AS (
    SELECT
        sku_id,
        AVG(units_sold) AS a
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
      AND stockout_days = 0
    GROUP BY sku_id
)

SELECT
    s.category,
    AVG(fp.a / bp.a) AS u
FROM skus s
JOIN bp
    ON s.sku_id = bp.sku_id
JOIN fp
    ON s.sku_id = fp.sku_id
GROUP BY s.category
""")

sql_uplift_dict = {}

for r in sql_uplift_rows:
    sql_uplift_dict[r["category"]] = r["u"]

for category in sorted(uplifts):

    py_uplift = round(
        sum(uplifts[category]) / len(uplifts[category]),
        4
    )

    sql_uplift = round(
        sql_uplift_dict[category],
        4
    )

    status = "OK"

    if abs(py_uplift - sql_uplift) >= 0.0001:
        status = "MISMATCH"
        failures += 1

    lines.append(
        f"{category} | uplift {py_uplift} | SQL {sql_uplift} | {status}"
    )

# ----------------------------------------------------inal Result
# ------------------------------------------------------------------

if failures == 0:
    lines.append("ALL CHECKS PASSED")
else:
    lines.append(f"CHECKS FAILED: {failures}")

print("\n".join(lines))