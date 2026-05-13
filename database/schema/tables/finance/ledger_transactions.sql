-- =========================================================
-- TABLE: ledger_transactions
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores high-level financial transaction records used
-- by the accounting and financial tracking subsystem.
--
-- This table acts as the financial transaction header
-- layer and is connected to:
--
-- - payments
-- - ledger entries
-- - invoices
-- - audit systems
--
-- Ledger transactions are used to group financial
-- operations into traceable accounting units.
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial traceability
-- - Transaction grouping support
-- - Accounting-oriented structure
-- - Audit compatibility
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE ledger_transactions (

    ledger_transaction_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    payment_id BIGINT,

    invoice_id BIGINT,

    transaction_reference VARCHAR(150) NOT NULL UNIQUE,

    transaction_type VARCHAR(100) NOT NULL,

    transaction_status VARCHAR(100) NOT NULL,

    transaction_date TIMESTAMP NOT NULL,

    transaction_description TEXT,

    total_amount DECIMAL(15,2) NOT NULL,

    currency_code VARCHAR(10) DEFAULT 'USD',

    is_reconciled BOOLEAN NOT NULL DEFAULT FALSE,

    reconciled_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_ledger_transactions_payment
    FOREIGN KEY (payment_id)
    REFERENCES payments(payment_id),

    CONSTRAINT fk_ledger_transactions_invoice
    FOREIGN KEY (invoice_id)
    REFERENCES invoices(invoice_id),

    CONSTRAINT fk_ledger_transactions_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_ledger_transactions_payment_id
ON ledger_transactions(payment_id);

CREATE INDEX idx_ledger_transactions_invoice_id
ON ledger_transactions(invoice_id);

CREATE INDEX idx_ledger_transactions_reference
ON ledger_transactions(transaction_reference);

CREATE INDEX idx_ledger_transactions_type
ON ledger_transactions(transaction_type);

CREATE INDEX idx_ledger_transactions_status
ON ledger_transactions(transaction_status);

CREATE INDEX idx_ledger_transactions_date
ON ledger_transactions(transaction_date);

CREATE INDEX idx_ledger_transactions_is_reconciled
ON ledger_transactions(is_reconciled);

CREATE INDEX idx_ledger_transactions_created_at
ON ledger_transactions(created_at);

CREATE INDEX idx_ledger_transactions_is_active
ON ledger_transactions(is_active);