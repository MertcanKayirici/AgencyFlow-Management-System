-- =========================================================
-- WORKFLOW INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines advanced indexing strategies for the workflow
-- and project management subsystem.
--
-- These indexes help optimize:
-- - project monitoring
-- - task assignment queries
-- - overdue analysis
-- - reporting workloads
-- - dashboard filtering
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow query optimization
-- - Composite index support
-- - Reporting acceleration
-- - Reduced relational lookup costs
--
-- =========================================================


-- =========================================================
-- PROJECTS INDEXES
-- =========================================================

CREATE INDEX idx_projects_status_due_date

ON projects (
    project_status,
    due_date
);


CREATE INDEX idx_projects_client_status

ON projects (
    client_id,
    project_status
);


CREATE INDEX idx_projects_priority_progress

ON projects (
    priority_level,
    progress_percentage
);


CREATE INDEX idx_projects_reporting

ON projects (
    start_date,
    due_date,
    is_active
);


-- =========================================================
-- TASKS INDEXES
-- =========================================================

CREATE INDEX idx_tasks_assignment_status

ON tasks (
    assigned_user_id,
    task_status_id
);


CREATE INDEX idx_tasks_project_priority

ON tasks (
    project_id,
    priority_id
);


CREATE INDEX idx_tasks_due_date_status

ON tasks (
    due_date,
    task_status_id
);


CREATE INDEX idx_tasks_workload_analysis

ON tasks (
    assigned_user_id,
    progress_percentage,
    due_date
);


CREATE INDEX idx_tasks_billable_reporting

ON tasks (
    is_billable,
    actual_hours
);


-- =========================================================
-- TASK COMMENTS INDEXES
-- =========================================================

CREATE INDEX idx_task_comments_task_created

ON task_comments (
    task_id,
    created_at
);


-- =========================================================
-- CLIENTS INDEXES
-- =========================================================

CREATE INDEX idx_clients_location_analysis

ON clients (
    country,
    city
);


CREATE INDEX idx_clients_activity_tracking

ON clients (
    is_active,
    created_at
);