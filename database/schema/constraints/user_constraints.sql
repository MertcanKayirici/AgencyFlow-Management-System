-- =========================================================
-- USER CONSTRAINTS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines user-related integrity constraints used by the
-- authentication and account management subsystems.
--
-- These constraints help protect:
-- - account consistency
-- - authentication integrity
-- - user data validity
-- - operational reliability
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Prevent invalid account states
-- - Enforce database-level validation
-- - Improve authentication reliability
-- - Protect identity-related data
--
-- =========================================================


-- =========================================================
-- USERS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE users

ADD CONSTRAINT chk_users_email

CHECK (
    email LIKE '%@%.%'
);


ALTER TABLE users

ADD CONSTRAINT chk_users_password_hash

CHECK (
    CHAR_LENGTH(password_hash) >= 8
);


ALTER TABLE users

ADD CONSTRAINT chk_users_first_name

CHECK (
    CHAR_LENGTH(first_name) >= 2
);


ALTER TABLE users

ADD CONSTRAINT chk_users_last_name

CHECK (
    CHAR_LENGTH(last_name) >= 2
);


-- =========================================================
-- CLIENTS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE clients

ADD CONSTRAINT chk_clients_email

CHECK (
    email LIKE '%@%.%'
);


ALTER TABLE clients

ADD CONSTRAINT chk_clients_company_name

CHECK (
    CHAR_LENGTH(company_name) >= 2
);


ALTER TABLE clients

ADD CONSTRAINT chk_clients_contact_person_name

CHECK (
    CHAR_LENGTH(contact_person_name) >= 2
);


-- =========================================================
-- ROLES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE roles

ADD CONSTRAINT chk_roles_role_name

CHECK (
    CHAR_LENGTH(role_name) >= 2
);


-- =========================================================
-- PERMISSIONS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE permissions

ADD CONSTRAINT chk_permissions_permission_name

CHECK (
    CHAR_LENGTH(permission_name) >= 3
);