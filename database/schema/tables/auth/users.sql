-- =========================================================
-- TABLE: users
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores system user accounts and authentication data.
--
-- This table is one of the core entities of the platform
-- and is connected to multiple domains including:
--
-- - authentication
-- - workflow
-- - finance
-- - notifications
-- - audit logging
--
-- Each user belongs to a role and may participate in:
-- - projects
-- - tasks
-- - financial operations
-- - activity tracking
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Role-based authorization support
-- - Unique email protection
-- - Audit tracking support
-- - Soft delete compatibility
-- - Scalable authentication structure
--
-- =========================================================

CREATE TABLE users (

    user_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    role_id BIGINT NOT NULL,

    first_name VARCHAR(100) NOT NULL,

    last_name VARCHAR(100) NOT NULL,

    full_name VARCHAR(200)
    GENERATED ALWAYS AS (
        CONCAT(first_name, ' ', last_name)
    ) STORED,

    email VARCHAR(255) NOT NULL UNIQUE,

    phone_number VARCHAR(30) UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    profile_image_url VARCHAR(500),

    last_login_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_users_role
    FOREIGN KEY (role_id)
    REFERENCES roles(role_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_users_role_id
ON users(role_id);

CREATE INDEX idx_users_email
ON users(email);

CREATE INDEX idx_users_is_active
ON users(is_active);

CREATE INDEX idx_users_created_at
ON users(created_at);