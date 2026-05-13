-- =========================================================
-- TABLE: tasks
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores workflow task records associated with projects,
-- users, and operational activities.
--
-- Tasks are one of the core workflow entities inside
-- the system and are heavily connected to:
--
-- - projects
-- - users
-- - task statuses
-- - priorities
-- - comments
-- - audit logs
--
-- Tasks are used to manage:
-- - operational workflows
-- - employee assignments
-- - project progress
-- - workload distribution
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow lifecycle tracking
-- - User assignment support
-- - Reporting compatibility
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE tasks (

    task_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    project_id BIGINT NOT NULL,

    assigned_user_id BIGINT NOT NULL,

    task_status_id BIGINT NOT NULL,

    priority_id BIGINT NOT NULL,

    task_title VARCHAR(255) NOT NULL,

    task_description TEXT,

    task_code VARCHAR(100) UNIQUE,

    start_date DATE,

    due_date DATE,

    completed_at TIMESTAMP NULL DEFAULT NULL,

    estimated_hours DECIMAL(10,2),

    actual_hours DECIMAL(10,2) DEFAULT 0,

    progress_percentage INT DEFAULT 0,

    is_billable BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id)
    REFERENCES projects(project_id),

    CONSTRAINT fk_tasks_assigned_user
    FOREIGN KEY (assigned_user_id)
    REFERENCES users(user_id),

    CONSTRAINT fk_tasks_status
    FOREIGN KEY (task_status_id)
    REFERENCES task_statuses(task_status_id),

    CONSTRAINT fk_tasks_priority
    FOREIGN KEY (priority_id)
    REFERENCES priorities(priority_id),

    CONSTRAINT fk_tasks_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_tasks_project_id
ON tasks(project_id);

CREATE INDEX idx_tasks_assigned_user_id
ON tasks(assigned_user_id);

CREATE INDEX idx_tasks_task_status_id
ON tasks(task_status_id);

CREATE INDEX idx_tasks_priority_id
ON tasks(priority_id);

CREATE INDEX idx_tasks_due_date
ON tasks(due_date);

CREATE INDEX idx_tasks_progress_percentage
ON tasks(progress_percentage);

CREATE INDEX idx_tasks_created_at
ON tasks(created_at);

CREATE INDEX idx_tasks_is_active
ON tasks(is_active);