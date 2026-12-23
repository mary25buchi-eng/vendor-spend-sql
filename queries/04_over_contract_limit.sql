-- Which vendors were invoiced above their annual contract limit?
SELECT v.vendor_name,
       v.category,
       c.annual_limit,
       ROUND(SUM(i.amount), 2)                                          AS invoiced,
       ROUND(SUM(i.amount) - c.annual_limit, 2)                         AS over_by,
       ROUND(100.0 * (SUM(i.amount) - c.annual_limit) / c.annual_limit, 1) AS over_pct
FROM invoices i
JOIN contracts c ON c.vendor_id = i.vendor_id
JOIN vendors v ON v.vendor_id = i.vendor_id
GROUP BY v.vendor_id
HAVING SUM(i.amount) > c.annual_limit
ORDER BY over_by DESC;
