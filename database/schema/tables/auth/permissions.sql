-- =========================================================
-- TABLE: permissions
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores system permission definitions used for
-- authorization and role-based access control.
--
-- This table works together with:
-- - roles
-- - users
--
-- Permissions define:
-- - what actions can be performed
-- - what resources can be accessed
-- - operational boundaries inside the platform
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - create_project
-- - delete_invoice
-- - manage_users
-- - process_payment
-- - view_reports
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized permission management
-- - Unique permission identifiers
-- - RBAC-ready structure
-- - Audit-friendly architecture
--
-- =========================================================

CREATE TABLE permissions (

    permission_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    permission_name VARCHAR(150) NOT NULL UNIQUE,

    permission_description TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_permissions_permission_name
ON permissions(permission_name);

CREATE INDEX idx_permissions_is_active
ON permissions(is_active);