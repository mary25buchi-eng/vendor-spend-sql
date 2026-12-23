"""Check that the queries find the problems placed in the data, and nothing else."""
from run_analysis import load, run

db = load()


def vendors(name, column=0):
    return sorted(row[column] for row in run(db, name)[1])


checks = {
    "3 duplicates found": vendors("03_possible_duplicates") == ["Vendor 04", "Vendor 11", "Vendor 19"],
    "2 vendors over limit": vendors("04_over_contract_limit") == ["Vendor 06", "Vendor 17"],
    "4 unapproved invoices": len(vendors("05_unapproved_invoices")) == 4,
    "2 contracts ending soon": vendors("06_contracts_ending_soon") == ["Vendor 03", "Vendor 12"],
    "category totals equal invoice total": abs(
        sum(row[-1] for row in run(db, "02_quarterly_category_spend")[1])
        - db.execute("SELECT SUM(amount) FROM invoices").fetchone()[0]) < 0.05,
}
for name, ok in checks.items():
    print("PASS" if ok else "FAIL", "", name)
raise SystemExit(0 if all(checks.values()) else 1)
