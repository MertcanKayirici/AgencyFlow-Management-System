-- =========================================================
-- FINANCE INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines advanced indexing strategies for the financial
-- subsystem.
--
-- These indexes help optimize:
-- - invoice searches
-- - payment lookups
-- - financial reporting
-- - ledger analysis
-- - balance tracking
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reporting optimization
-- - Composite index support
-- - Financial query acceleration
-- - Reduced full table scans
--
-- =========================================================


-- =========================================================
-- INVOICES INDEXES
-- =========================================================

CREATE INDEX idx_invoices_status_due_date

ON invoices (
    invoice_status,
    due_date
);


CREATE INDEX idx_invoices_client_project

ON invoices (
    client_id,
    project_id
);


CREATE INDEX idx_invoices_payment_tracking

ON invoices (
    is_paid,
    due_date,
    total_amount
);


-- =========================================================
-- PAYMENTS INDEXES
-- =========================================================

CREATE INDEX idx_payments_date_status

ON payments (
    payment_date,
    payment_status
);


CREATE INDEX idx_payments_invoice_date

ON payments (
    invoice_id,
    payment_date
);


CREATE INDEX idx_payments_financial_reporting

ON payments (
    currency_code,
    payment_status,
    payment_date
);


-- =========================================================
-- LEDGER TRANSACTIONS INDEXES
-- =========================================================

CREATE INDEX idx_ledger_transactions_type_status

ON ledger_transactions (
    transaction_type,
    transaction_status
);


CREATE INDEX idx_ledger_transactions_date_reporting

ON ledger_transactions (
    transaction_date,
    currency_code
);


-- =========================================================
-- LEDGER ENTRIES INDEXES
-- =========================================================

CREATE INDEX idx_ledger_entries_account_entry_date

ON ledger_entries (
    account_name,
    entry_date
);


CREATE INDEX idx_ledger_entries_transaction_lookup

ON ledger_entries (
    ledger_transaction_id,
    entry_type
);


-- =========================================================
-- ACCOUNT BALANCES INDEXES
-- =========================================================

CREATE INDEX idx_account_balances_type_status

ON account_balances (
    account_type,
    balance_status
);


CREATE INDEX idx_account_balances_transaction_tracking

ON account_balances (
    last_transaction_at,
    current_balance
);