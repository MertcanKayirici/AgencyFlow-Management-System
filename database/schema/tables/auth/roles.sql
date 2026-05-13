-- =========================================================
-- TABLE: roles
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores system role definitions used for authorization
-- and access management across the platform.
--
-- This table is part of the authentication domain.
--
-- Roles determine:
-- - user permissions
-- - access boundaries
-- - operational authority
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - Super Admin
-- - Project Manager
-- - Developer
-- - Finance Manager
-- - Client
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized role management
-- - Unique role naming
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE roles (

    role_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    role_name VARCHAR(100) NOT NULL UNIQUE,

    role_description TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_roles_role_name
ON roles(role_name);

CREATE INDEX idx_roles_is_active
ON roles(is_active);