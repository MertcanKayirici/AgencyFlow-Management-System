-- =========================================================
-- VIEW: vw_overdue_tasks
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a reporting view for overdue and incomplete
-- workflow tasks.
--
-- This view is designed to help identify:
-- - delayed operations
-- - overdue assignments
-- - workload bottlenecks
-- - critical workflow issues
--
-- The view combines:
-- - task details
-- - assigned user information
-- - project information
-- - task priority
-- - task status
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow monitoring support
-- - Deadline analysis
-- - Operational reporting optimization
-- - Dashboard compatibility
--
-- =========================================================

CREATE VIEW vw_overdue_tasks AS

SELECT

    t.task_id,

    t.task_title,

    t.task_code,

    p.project_name,

    p.project_code,

    CONCAT(u.first_name, ' ', u.last_name)
    AS assigned_user,

    ts.status_name AS task_status,

    pr.priority_name,

    pr.priority_level,

    t.start_date,

    t.due_date,

    DATEDIFF(CURRENT_DATE, t.due_date)
    AS overdue_days,

    t.progress_percentage,

    t.estimated_hours,

    t.actual_hours,

    t.created_at

FROM tasks t

INNER JOIN projects p
ON t.project_id = p.project_id

INNER JOIN users u
ON t.assigned_user_id = u.user_id

INNER JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

INNER JOIN priorities pr
ON t.priority_id = pr.priority_id

WHERE
    t.due_date < CURRENT_DATE
    AND ts.is_closed_status = FALSE
    AND t.is_active = TRUE
    AND t.deleted_at IS NULL

ORDER BY
    overdue_days DESC,
    pr.priority_level DESC;