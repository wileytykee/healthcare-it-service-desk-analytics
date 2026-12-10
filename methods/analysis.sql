CREATE UNIQUE INDEX IF NOT EXISTS incident_id ON incidents(ticket_id);
CREATE INDEX IF NOT EXISTS incident_month ON incidents(opened_month);
DROP VIEW IF EXISTS kpi_summary;
CREATE VIEW kpi_summary AS
WITH v AS (
 SELECT hours_to_resolve AS h, row_number() OVER (ORDER BY hours_to_resolve) AS rn,
        count(*) OVER () AS n FROM incidents WHERE resolution_status='Valid'
)
SELECT count(*) AS tickets,
       count(hours_to_resolve) AS valid_resolution_tickets,
       count(*)-count(hours_to_resolve) AS excluded_resolution_tickets,
       (SELECT avg(h) FROM v WHERE rn IN ((n+1)/2,(n+2)/2)) AS median_hours,
       (SELECT h FROM v WHERE rn=(9*n+9)/10) AS p90_hours,
       sum(over_24h) AS tickets_over_24h,
       round(1.0*sum(over_24h)/nullif(count(hours_to_resolve),0),5) AS over_24h_rate,
       sum(CASE WHEN reopen_count>0 THEN 1 ELSE 0 END) AS reopened_tickets
FROM incidents;
DROP VIEW IF EXISTS monthly_kpis;
CREATE VIEW monthly_kpis AS
SELECT opened_month, count(*) AS tickets, count(hours_to_resolve) AS valid_tickets,
       round(avg(hours_to_resolve),2) AS average_hours, sum(over_24h) AS tickets_over_24h,
       round(1.0*sum(over_24h)/nullif(count(hours_to_resolve),0),5) AS over_24h_rate
FROM incidents GROUP BY opened_month ORDER BY opened_month;
DROP VIEW IF EXISTS category_bottlenecks;
CREATE VIEW category_bottlenecks AS
WITH ranked AS (
 SELECT category, hours_to_resolve, over_24h,
        row_number() OVER(PARTITION BY category ORDER BY hours_to_resolve) AS rn,
        count(*) OVER(PARTITION BY category) AS n
 FROM incidents WHERE resolution_status='Valid'
)
SELECT category, count(*) AS valid_tickets, sum(over_24h) AS tickets_over_24h,
       round(1.0*sum(over_24h)/count(*),5) AS over_24h_rate,
       round(avg(CASE WHEN rn IN ((n+1)/2,(n+2)/2) THEN hours_to_resolve END),2) AS median_hours
FROM ranked GROUP BY category HAVING count(*)>=100
ORDER BY tickets_over_24h DESC, category;
DROP VIEW IF EXISTS priority_profile;
CREATE VIEW priority_profile AS
SELECT priority,count(*) AS tickets,count(hours_to_resolve) AS valid_tickets,
       sum(over_24h) AS tickets_over_24h,
       round(1.0*sum(over_24h)/nullif(count(hours_to_resolve),0),5) AS over_24h_rate
FROM incidents GROUP BY priority ORDER BY priority;
