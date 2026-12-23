-- Which contracts end within 90 days of 31 December 2025, and do they renew automatically?
SELECT v.vendor_name,
       v.risk_tier,
       c.end_date,
       CAST(julianday(c.end_date) - julianday('2025-12-31') AS INTEGER) AS days_left,
       c.auto_renews,
       ROUND(SUM(i.amount), 2) AS spend_2025
FROM contracts c
JOIN vendors v ON v.vendor_id = c.vendor_id
JOIN invoices i ON i.vendor_id = c.vendor_id
WHERE julianday(c.end_date) - julianday('2025-12-31') BETWEEN 0 AND 90
GROUP BY v.vendor_id
ORDER BY c.end_date, spend_2025 DESC;
