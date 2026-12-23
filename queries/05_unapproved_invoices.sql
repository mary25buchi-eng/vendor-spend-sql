-- Which invoices were recorded without approval?
SELECT i.invoice_number, v.vendor_name, v.risk_tier, i.invoice_date, i.amount
FROM invoices i
JOIN vendors v ON v.vendor_id = i.vendor_id
WHERE i.approved = 'N'
ORDER BY i.amount DESC;
