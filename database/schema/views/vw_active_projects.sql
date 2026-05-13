-- =========================================================
-- VIEW: vw_active_projects
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a centralized reporting view for active
-- projects across the workflow system.
--
-- This view combines:
-- - project information
-- - client information
-- - financial data
-- - task statistics
--
-- The view is designed for:
-- - dashboards
-- - reporting systems
-- - project monitoring
-- - operational analysis
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reporting-oriented structure
-- - Aggregated workflow statistics
-- - Financial visibility
-- - Optimized JOIN operations
--
-- =========================================================

CREATE VIEW vw_active_projects AS

SELECT

    p.project_id,

    p.project_name,

    p.project_code,

    c.company_name AS client_company,

    p.project_status,

    p.priority_level,

    p.start_date,

    p.due_date,

    p.progress_percentage,

    p.estimated_budget,

    p.actual_cost,

    COUNT(t.task_id) AS total_tasks,

    SUM(
        CASE
            WHEN ts.status_name = 'Completed'
            THEN 1
            ELSE 0
        END
    ) AS completed_tasks,

    ROUND(
        (
            SUM(
                CASE
                    WHEN ts.status_name = 'Completed'
                    THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(t.task_id), 0)
        ) * 100,
        2
    ) AS task_completion_rate,

    COUNT(i.invoice_id) AS total_invoices,

    COALESCE(SUM(i.total_amount), 0) AS total_invoice_amount,

    p.created_at

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

LEFT JOIN tasks t
ON p.project_id = t.project_id

LEFT JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

LEFT JOIN invoices i
ON p.project_id = i.project_id

WHERE p.is_active = TRUE
AND p.deleted_at IS NULL

GROUP BY
    p.project_id,
    p.project_name,
    p.project_code,
    c.company_name,
    p.project_status,
    p.priority_level,
    p.start_date,
    p.due_date,
    p.progress_percentage,
    p.estimated_budget,
    p.actual_cost,
    p.created_at;