-- =========================================================
-- TABLE: invoices
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores invoice records generated for client projects.
--
-- Invoices are part of the financial management module
-- and are connected to:
--
-- - clients
-- - projects
-- - payments
-- - ledger transactions
-- - audit systems
--
-- This table is responsible for tracking:
-- - billing operations
-- - payment status
-- - due dates
-- - financial obligations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial consistency support
-- - Reporting compatibility
-- - Transaction-safe architecture
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE invoices (

    invoice_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    client_id BIGINT NOT NULL,

    project_id BIGINT NOT NULL,

    invoice_number VARCHAR(100) NOT NULL UNIQUE,

    invoice_status VARCHAR(100) NOT NULL,

    issue_date DATE NOT NULL,

    due_date DATE NOT NULL,

    subtotal_amount DECIMAL(15,2) NOT NULL,

    tax_amount DECIMAL(15,2) DEFAULT 0,

    discount_amount DECIMAL(15,2) DEFAULT 0,

    total_amount DECIMAL(15,2) NOT NULL,

    paid_amount DECIMAL(15,2) DEFAULT 0,

    currency_code VARCHAR(10) DEFAULT 'USD',

    invoice_notes TEXT,

    is_paid BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id)
    REFERENCES clients(client_id),

    CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id)
    REFERENCES projects(project_id),

    CONSTRAINT fk_invoices_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_invoices_client_id
ON invoices(client_id);

CREATE INDEX idx_invoices_project_id
ON invoices(project_id);

CREATE INDEX idx_invoices_invoice_number
ON invoices(invoice_number);

CREATE INDEX idx_invoices_invoice_status
ON invoices(invoice_status);

CREATE INDEX idx_invoices_due_date
ON invoices(due_date);

CREATE INDEX idx_invoices_is_paid
ON invoices(is_paid);

CREATE INDEX idx_invoices_created_at
ON invoices(created_at);

CREATE INDEX idx_invoices_is_active
ON invoices(is_active);