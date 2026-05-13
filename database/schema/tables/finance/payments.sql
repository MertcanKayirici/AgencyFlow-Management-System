-- =========================================================
-- TABLE: payments
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores payment transactions associated with invoices.
--
-- Payments are part of the financial subsystem and are
-- connected to:
--
-- - invoices
-- - ledger transactions
-- - account balances
-- - audit systems
--
-- This table is responsible for tracking:
-- - payment processing
-- - transaction references
-- - payment methods
-- - financial consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Transaction-safe structure
-- - Financial audit compatibility
-- - Payment traceability
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE payments (

    payment_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    invoice_id BIGINT NOT NULL,

    payment_reference VARCHAR(150) NOT NULL UNIQUE,

    payment_method VARCHAR(100) NOT NULL,

    payment_status VARCHAR(100) NOT NULL,

    payment_amount DECIMAL(15,2) NOT NULL,

    currency_code VARCHAR(10) DEFAULT 'USD',

    transaction_fee DECIMAL(15,2) DEFAULT 0,

    payment_date TIMESTAMP NOT NULL,

    external_transaction_id VARCHAR(255),

    payment_notes TEXT,

    is_refunded BOOLEAN NOT NULL DEFAULT FALSE,

    refunded_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_payments_invoice
    FOREIGN KEY (invoice_id)
    REFERENCES invoices(invoice_id),

    CONSTRAINT fk_payments_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_payments_invoice_id
ON payments(invoice_id);

CREATE INDEX idx_payments_payment_reference
ON payments(payment_reference);

CREATE INDEX idx_payments_payment_status
ON payments(payment_status);

CREATE INDEX idx_payments_payment_method
ON payments(payment_method);

CREATE INDEX idx_payments_payment_date
ON payments(payment_date);

CREATE INDEX idx_payments_is_refunded
ON payments(is_refunded);

CREATE INDEX idx_payments_created_at
ON payments(created_at);

CREATE INDEX idx_payments_is_active
ON payments(is_active);