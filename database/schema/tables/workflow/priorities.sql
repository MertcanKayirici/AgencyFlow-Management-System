-- =========================================================
-- TABLE: priorities
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores predefined priority levels used by the
-- task and project management modules.
--
-- Priority definitions help standardize:
-- - task urgency
-- - workflow importance
-- - reporting analysis
-- - workload management
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - Low
-- - Medium
-- - High
-- - Critical
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lookup-table architecture
-- - Standardized priority management
-- - Reporting compatibility
-- - Filtering optimization
--
-- =========================================================

CREATE TABLE priorities (

    priority_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    priority_name VARCHAR(100) NOT NULL UNIQUE,

    priority_description TEXT,

    priority_level INT NOT NULL,

    priority_color VARCHAR(30),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_priorities_priority_name
ON priorities(priority_name);

CREATE INDEX idx_priorities_priority_level
ON priorities(priority_level);

CREATE INDEX idx_priorities_is_active
ON priorities(is_active);