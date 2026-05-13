-- =========================================================
-- TABLE: projects
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores project records associated with clients and
-- workflow operations.
--
-- Projects are one of the central entities of the system
-- and connect multiple modules including:
--
-- - workflow
-- - finance
-- - reporting
-- - notifications
-- - audit logging
--
-- Each project belongs to a client and may contain:
-- - tasks
-- - invoices
-- - financial records
-- - activity logs
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Client-project relationship support
-- - Workflow lifecycle tracking
-- - Financial integration readiness
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE projects (

    project_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    client_id BIGINT NOT NULL,

    project_name VARCHAR(255) NOT NULL,

    project_code VARCHAR(100) NOT NULL UNIQUE,

    project_description TEXT,

    project_status VARCHAR(100) NOT NULL,

    priority_level VARCHAR(50),

    start_date DATE NOT NULL,

    due_date DATE,

    completed_at TIMESTAMP NULL DEFAULT NULL,

    estimated_budget DECIMAL(15,2),

    actual_cost DECIMAL(15,2) DEFAULT 0,

    progress_percentage INT DEFAULT 0,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_projects_client
    FOREIGN KEY (client_id)
    REFERENCES clients(client_id),

    CONSTRAINT fk_projects_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_projects_client_id
ON projects(client_id);

CREATE INDEX idx_projects_project_code
ON projects(project_code);

CREATE INDEX idx_projects_project_status
ON projects(project_status);

CREATE INDEX idx_projects_priority_level
ON projects(priority_level);

CREATE INDEX idx_projects_due_date
ON projects(due_date);

CREATE INDEX idx_projects_created_at
ON projects(created_at);

CREATE INDEX idx_projects_is_active
ON projects(is_active);