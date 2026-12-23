-- Same vendor, same amount, and the same invoice number once dashes, spaces and case are ignored.
WITH cleaned AS (
    SELECT invoice_id, vendor_id, invoice_number, invoice_date, amount,
           UPPER(REPLACE(REPLACE(invoice_number, '-', ''), ' ', '')) AS clean_number
    FROM invoices
)
SELECT v.vendor_name,
       a.invoice_number AS first_invoice,
       b.invoice_number AS possible_duplicate,
       a.invoice_date   AS first_date,
       b.invoice_date   AS second_date,
       b.amount         AS amount_at_risk
FROM cleaned a
JOIN cleaned b ON b.vendor_id = a.vendor_id
              AND b.clean_number = a.clean_number
              AND b.amount = a.amount
              AND b.invoice_id > a.invoice_id
JOIN vendors v ON v.vendor_id = a.vendor_id
ORDER BY b.amount DESC;
