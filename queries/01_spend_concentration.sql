-- Which vendors take most of the money, and how quickly does it add up?
WITH spend AS (
    SELECT v.vendor_name, v.category, v.risk_tier, SUM(i.amount) AS total
    FROM invoices i
    JOIN vendors v ON v.vendor_id = i.vendor_id
    GROUP BY v.vendor_id
)
SELECT vendor_name,
       category,
       risk_tier,
       ROUND(total, 2)                                                       AS spend,
       ROUND(100.0 * total / SUM(total) OVER (), 1)                          AS share_pct,
       ROUND(100.0 * SUM(total) OVER (ORDER BY total DESC) / SUM(total) OVER (), 1) AS running_pct
FROM spend
ORDER BY total DESC
LIMIT 10;
