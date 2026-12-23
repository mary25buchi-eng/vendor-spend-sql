-- How does spend move by quarter in each category?
SELECT v.category,
       ROUND(SUM(CASE WHEN strftime('%m', invoice_date) BETWEEN '01' AND '03' THEN amount ELSE 0 END), 2) AS q1,
       ROUND(SUM(CASE WHEN strftime('%m', invoice_date) BETWEEN '04' AND '06' THEN amount ELSE 0 END), 2) AS q2,
       ROUND(SUM(CASE WHEN strftime('%m', invoice_date) BETWEEN '07' AND '09' THEN amount ELSE 0 END), 2) AS q3,
       ROUND(SUM(CASE WHEN strftime('%m', invoice_date) BETWEEN '10' AND '12' THEN amount ELSE 0 END), 2) AS q4,
       ROUND(SUM(amount), 2) AS full_year
FROM invoices i
JOIN vendors v ON v.vendor_id = i.vendor_id
GROUP BY v.category
ORDER BY full_year DESC;
