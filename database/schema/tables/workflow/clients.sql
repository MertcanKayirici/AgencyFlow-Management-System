-- =========================================================
-- TABLE: clients
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores client and company information for the workflow
-- and financial management modules.
--
-- Clients may:
-- - own projects
-- - receive invoices
-- - make payments
-- - receive notifications
--
-- This table acts as one of the core business entities
-- inside the platform.
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized client management
-- - Unique email protection
-- - Business-oriented structure
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE clients (

    client_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    company_name VARCHAR(200) NOT NULL,

    contact_person_name VARCHAR(200) NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE,

    phone_number VARCHAR(30) UNIQUE,

    company_website VARCHAR(255),

    tax_number VARCHAR(100),

    country VARCHAR(100),

    city VARCHAR(100),

    address TEXT,

    notes TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_clients_company_name
ON clients(company_name);

CREATE INDEX idx_clients_email
ON clients(email);

CREATE INDEX idx_clients_country
ON clients(country);

CREATE INDEX idx_clients_is_active
ON clients(is_active);

CREATE INDEX idx_clients_created_at
ON clients(created_at);