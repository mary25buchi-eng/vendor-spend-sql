"""Create the invented sample data, including a few problems for the queries to find."""
import csv
import random
from datetime import date, timedelta
from pathlib import Path

random.seed(7)
DATA = Path(__file__).parent / "data"
DATA.mkdir(exist_ok=True)
CATEGORIES = {"Software": 9000, "Consulting": 14000, "Facilities": 5000, "Marketing": 6000, "Data services": 11000}
vendors, contracts, invoices = [], [], []

for i in range(1, 26):
    category = list(CATEGORIES)[i % 5]
    tier = "Critical" if i in (3, 4, 9, 14) else random.choice(["High", "Medium", "Low"])
    vendors.append([i, f"Vendor {i:02d}", category, tier])
    monthly = CATEGORIES[category] * random.uniform(0.5, 1.5) * (3 if i in (4, 9) else 1)
    total = 0
    for month in range(1, 13):
        amount = round(monthly * random.uniform(0.9, 1.1), 2)
        total += amount
        invoices.append([i, f"INV-{i:02d}-{month:03d}", date(2025, month, random.randint(1, 25)), amount, "Y"])
    limit = round(total * (0.85 if i in (6, 17) else 1.12), -3)
    end = date(2026, 2, 15) if i in (3, 12) else date(2026, random.randint(6, 12), 28)
    contracts.append([i, limit, end, "Y" if i in (3, 20) else "N"])

# Problems on purpose: 3 duplicates and 4 unapproved invoices
for index, new_number in ((40, "INV04-005"), (130, "INV 11 011"), (222, "inv-19-007")):
    v, _, day, amount, _ = invoices[index]
    invoices.append([v, new_number, day + timedelta(days=6), amount, "Y"])
for index in (15, 88, 171, 260):
    invoices[index][4] = "N"


def save(name, header, rows):
    with open(DATA / name, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(header)
        writer.writerows(rows)


save("vendors.csv", ["vendor_id", "vendor_name", "category", "risk_tier"], vendors)
save("contracts.csv", ["vendor_id", "annual_limit", "end_date", "auto_renews"], contracts)
save("invoices.csv", ["invoice_id", "vendor_id", "invoice_number", "invoice_date", "amount", "approved"],
     [[n, *row] for n, row in enumerate(sorted(invoices, key=lambda r: (r[2], r[0])), start=1)])
