-- =========================================================
-- TABLE: account_balances
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores calculated account balance information used by
-- the financial management subsystem.
--
-- This table is responsible for tracking:
-- - current balances
-- - financial summaries
-- - account-level calculations
-- - balance consistency
--
-- Account balances may be updated through:
-- - payments
-- - ledger transactions
-- - financial triggers
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial consistency support
-- - Fast balance lookup
-- - Reporting optimization
-- - Audit compatibility
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE account_balances (

    account_balance_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    account_name VARCHAR(150) NOT NULL UNIQUE,

    account_type VARCHAR(100) NOT NULL,

    current_balance DECIMAL(15,2) NOT NULL DEFAULT 0,

    currency_code VARCHAR(10) DEFAULT 'USD',

    last_transaction_at TIMESTAMP NULL DEFAULT NULL,

    balance_status VARCHAR(100),

    balance_notes TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_account_balances_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_account_balances_account_type
ON account_balances(account_type);

CREATE INDEX idx_account_balances_balance_status
ON account_balances(balance_status);

CREATE INDEX idx_account_balances_last_transaction_at
ON account_balances(last_transaction_at);

CREATE INDEX idx_account_balances_created_at
ON account_balances(created_at);

CREATE INDEX idx_account_balances_is_active
ON account_balances(is_active);