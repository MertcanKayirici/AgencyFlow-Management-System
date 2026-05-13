-- =========================================================
-- TABLE: ledger_entries
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores detailed accounting entries associated with
-- ledger transactions.
--
-- Each ledger transaction may contain multiple ledger
-- entries representing debit and credit movements.
--
-- This table is responsible for:
-- - transaction breakdowns
-- - financial movement tracking
-- - accounting traceability
-- - balance consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Accounting-oriented structure
-- - Financial consistency support
-- - Transaction traceability
-- - Audit compatibility
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE ledger_entries (

    ledger_entry_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    ledger_transaction_id BIGINT NOT NULL,

    entry_type VARCHAR(50) NOT NULL,

    account_name VARCHAR(150) NOT NULL,

    debit_amount DECIMAL(15,2) DEFAULT 0,

    credit_amount DECIMAL(15,2) DEFAULT 0,

    entry_description TEXT,

    entry_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_ledger_entries_transaction
    FOREIGN KEY (ledger_transaction_id)
    REFERENCES ledger_transactions(ledger_transaction_id),

    CONSTRAINT fk_ledger_entries_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_ledger_entries_transaction_id
ON ledger_entries(ledger_transaction_id);

CREATE INDEX idx_ledger_entries_entry_type
ON ledger_entries(entry_type);

CREATE INDEX idx_ledger_entries_account_name
ON ledger_entries(account_name);

CREATE INDEX idx_ledger_entries_entry_date
ON ledger_entries(entry_date);

CREATE INDEX idx_ledger_entries_created_at
ON ledger_entries(created_at);

CREATE INDEX idx_ledger_entries_is_active
ON ledger_entries(is_active);