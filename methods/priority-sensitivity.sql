-- Run against 04 - SQL/healthcare_it.sqlite from the portfolio ZIP.
-- Use the same pooled priority weights for both categories.
WITH strata AS (
    SELECT category, priority,
           COUNT(*) AS valid_n,
           SUM(CASE WHEN hours_to_resolve > 24 THEN 1 ELSE 0 END) AS delayed_n
    FROM incidents
    WHERE resolution_status = 'Valid'
      AND category IN ('Category 46', 'Category 53')
    GROUP BY category, priority
),
weights AS (
    SELECT priority,
           SUM(valid_n) AS pooled_n,
           1.0 * SUM(valid_n) / SUM(SUM(valid_n)) OVER () AS weight
    FROM strata
    GROUP BY priority
),
rates AS (
    SELECT s.category,
           SUM(s.valid_n) AS valid_n,
           SUM(s.delayed_n) AS delayed_n,
           1.0 * SUM(s.delayed_n) / SUM(s.valid_n) AS observed_rate,
           SUM(w.weight * s.delayed_n / s.valid_n) AS standardized_rate,
           SUM(w.weight) AS common_support_weight
    FROM strata AS s
    JOIN weights AS w ON s.priority = w.priority
    GROUP BY s.category
)
SELECT category, valid_n, delayed_n,
       ROUND(100 * observed_rate, 2) AS observed_pct,
       ROUND(100 * standardized_rate, 2) AS standardized_pct,
       ROUND(common_support_weight, 6) AS common_support_weight
FROM rates
ORDER BY category;

-- common_support_weight must be 1 for each category. If a new dataset has
-- unmatched priorities, investigate them before comparing standardized rates.
