CREATE TABLE vendors (
    vendor_id   INTEGER PRIMARY KEY,
    vendor_name TEXT NOT NULL,
    category    TEXT NOT NULL,
    risk_tier   TEXT NOT NULL
);

CREATE TABLE contracts (
    vendor_id    INTEGER PRIMARY KEY REFERENCES vendors (vendor_id),
    annual_limit REAL NOT NULL,
    end_date     TEXT NOT NULL,
    auto_renews  TEXT NOT NULL CHECK (auto_renews IN ('Y', 'N'))
);

CREATE TABLE invoices (
    invoice_id     INTEGER PRIMARY KEY,
    vendor_id      INTEGER NOT NULL REFERENCES vendors (vendor_id),
    invoice_number TEXT NOT NULL,
    invoice_date   TEXT NOT NULL,
    amount         REAL NOT NULL,
    approved       TEXT NOT NULL CHECK (approved IN ('Y', 'N'))
);
