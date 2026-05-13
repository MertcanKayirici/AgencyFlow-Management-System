-- =========================================================
-- WORKFLOW CONSTRAINTS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines workflow-related integrity constraints used by
-- the project and task management subsystems.
--
-- These constraints help protect:
-- - workflow consistency
-- - valid task progress
-- - valid project timelines
-- - operational data accuracy
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Prevent invalid workflow states
-- - Enforce business logic at database level
-- - Improve reporting reliability
-- - Reduce inconsistent operational data
--
-- =========================================================


-- =========================================================
-- PROJECTS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE projects

ADD CONSTRAINT chk_projects_progress_percentage

CHECK (
    progress_percentage >= 0
    AND progress_percentage <= 100
);


ALTER TABLE projects

ADD CONSTRAINT chk_projects_budget

CHECK (
    estimated_budget >= 0
);


ALTER TABLE projects

ADD CONSTRAINT chk_projects_actual_cost

CHECK (
    actual_cost >= 0
);


ALTER TABLE projects

ADD CONSTRAINT chk_projects_dates

CHECK (
    due_date IS NULL
    OR due_date >= start_date
);


-- =========================================================
-- TASKS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_progress_percentage

CHECK (
    progress_percentage >= 0
    AND progress_percentage <= 100
);


ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_estimated_hours

CHECK (
    estimated_hours >= 0
);


ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_actual_hours

CHECK (
    actual_hours >= 0
);


ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_dates

CHECK (
    due_date IS NULL
    OR due_date >= start_date
);


-- =========================================================
-- PRIORITIES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE priorities

ADD CONSTRAINT chk_priorities_priority_level

CHECK (
    priority_level >= 1
);