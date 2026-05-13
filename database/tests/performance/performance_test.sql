-- =========================================================
-- TEST: PERFORMANCE TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Evaluates query execution performance across core
-- AgencyFlow workflow and financial operations.
--
-- This test helps identify:
-- - slow queries
-- - inefficient joins
-- - reporting bottlenecks
-- - indexing effectiveness
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - workflow reporting
-- - financial aggregation
-- - workload analysis
-- - dashboard queries
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Performance benchmarking
-- - Query optimization support
-- - Reporting scalability testing
-- - Large dataset readiness
--
-- =========================================================


-- =========================================================
-- TEST 1
-- ACTIVE PROJECT REPORTING
-- =========================================================

SELECT

    p.project_id,

    p.project_name,

    c.company_name,

    p.project_status,

    p.progress_percentage,

    p.due_date

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

WHERE
    p.project_status = 'In Progress'

ORDER BY
    p.due_date ASC;


-- =========================================================
-- TEST 2
-- OVERDUE TASK ANALYSIS
-- =========================================================

SELECT

    t.task_id,

    t.task_title,

    CONCAT(u.first_name, ' ', u.last_name)
    AS assigned_user,

    t.due_date,

    pr.priority_name

FROM tasks t

INNER JOIN users u
ON t.assigned_user_id = u.user_id

INNER JOIN priorities pr
ON t.priority_id = pr.priority_id

WHERE
    t.due_date < CURRENT_DATE
    AND t.deleted_at IS NULL

ORDER BY
    t.due_date ASC;


-- =========================================================
-- TEST 3
-- FINANCIAL REPORTING
-- =========================================================

SELECT

    i.invoice_number,

    c.company_name,

    i.total_amount,

    i.paid_amount,

    (
        i.total_amount - i.paid_amount
    ) AS remaining_balance

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

ORDER BY
    remaining_balance DESC;


-- =========================================================
-- TEST 4
-- USER WORKLOAD ANALYSIS
-- =========================================================

SELECT

    CONCAT(u.first_name, ' ', u.last_name)
    AS full_name,

    COUNT(t.task_id)
    AS active_task_count

FROM users u

LEFT JOIN tasks t
ON u.user_id = t.assigned_user_id

GROUP BY
    u.user_id,
    full_name

ORDER BY
    active_task_count DESC;


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Use EXPLAIN on queries
-- - Compare execution times
-- - Validate index usage
-- - Detect full table scans
--
-- =========================================================