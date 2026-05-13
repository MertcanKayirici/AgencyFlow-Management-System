-- =========================================================
-- TABLE: task_statuses
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores predefined task status definitions used by
-- the workflow management system.
--
-- This table centralizes task state management and helps
-- standardize workflow operations across the platform.
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - Pending
-- - In Progress
-- - Completed
-- - Cancelled
-- - Overdue
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lookup-table architecture
-- - Standardized workflow states
-- - Reporting compatibility
-- - Filtering optimization
--
-- =========================================================

CREATE TABLE task_statuses (

    task_status_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    status_name VARCHAR(100) NOT NULL UNIQUE,

    status_description TEXT,

    status_color VARCHAR(30),

    is_closed_status BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_task_statuses_status_name
ON task_statuses(status_name);

CREATE INDEX idx_task_statuses_is_closed_status
ON task_statuses(is_closed_status);

CREATE INDEX idx_task_statuses_is_active
ON task_statuses(is_active);