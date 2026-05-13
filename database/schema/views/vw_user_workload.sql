-- =========================================================
-- VIEW: vw_user_workload
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a workload and productivity reporting view
-- for system users.
--
-- This view is designed to analyze:
-- - assigned task volume
-- - completion rates
-- - overdue workloads
-- - estimated vs actual work hours
--
-- The view combines:
-- - user information
-- - task statistics
-- - workload metrics
-- - performance indicators
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workforce analysis support
-- - Reporting optimization
-- - Dashboard compatibility
-- - Aggregated productivity metrics
--
-- =========================================================

CREATE VIEW vw_user_workload AS

SELECT

    u.user_id,

    CONCAT(u.first_name, ' ', u.last_name)
    AS full_name,

    r.role_name,

    COUNT(t.task_id)
    AS total_tasks,

    SUM(
        CASE
            WHEN ts.is_closed_status = TRUE
            THEN 1
            ELSE 0
        END
    ) AS completed_tasks,

    SUM(
        CASE
            WHEN ts.is_closed_status = FALSE
            THEN 1
            ELSE 0
        END
    ) AS active_tasks,

    SUM(
        CASE
            WHEN t.due_date < CURRENT_DATE
            AND ts.is_closed_status = FALSE
            THEN 1
            ELSE 0
        END
    ) AS overdue_tasks,

    ROUND(
        (
            SUM(
                CASE
                    WHEN ts.is_closed_status = TRUE
                    THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(t.task_id), 0)
        ) * 100,
        2
    ) AS completion_rate,

    COALESCE(SUM(t.estimated_hours), 0)
    AS total_estimated_hours,

    COALESCE(SUM(t.actual_hours), 0)
    AS total_actual_hours,

    AVG(t.progress_percentage)
    AS average_progress_percentage,

    u.created_at

FROM users u

INNER JOIN roles r
ON u.role_id = r.role_id

LEFT JOIN tasks t
ON u.user_id = t.assigned_user_id

LEFT JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

WHERE
    u.is_active = TRUE
    AND u.deleted_at IS NULL

GROUP BY
    u.user_id,
    full_name,
    r.role_name,
    u.created_at;