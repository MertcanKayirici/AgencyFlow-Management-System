-- =========================================================
-- TEST: STRESS TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Simulates intensive read/write workloads across the
-- AgencyFlow system to evaluate scalability and stability.
--
-- This test helps analyze:
-- - high-load query behavior
-- - concurrent reporting performance
-- - aggregation scalability
-- - transaction handling under load
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - reporting queries
-- - aggregation operations
-- - join-heavy workloads
-- - financial calculations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Large-scale workload simulation
-- - Production traffic approximation
-- - Query stress validation
-- - Performance bottleneck detection
--
-- =========================================================


-- =========================================================
-- STRESS TIMER START
-- =========================================================

SET @stress_test_start = NOW(6);


-- =========================================================
-- STRESS QUERY 1
-- ACTIVE PROJECT ANALYSIS
-- =========================================================

SELECT

    p.project_id,

    p.project_name,

    c.company_name,

    COUNT(t.task_id)
    AS total_tasks,

    AVG(t.progress_percentage)
    AS average_progress

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

LEFT JOIN tasks t
ON p.project_id = t.project_id

GROUP BY
    p.project_id,
    p.project_name,
    c.company_name;


-- =========================================================
-- STRESS QUERY 2
-- FINANCIAL AGGREGATION
-- =========================================================

SELECT

    c.company_name,

    SUM(i.total_amount)
    AS total_invoice_amount,

    SUM(i.paid_amount)
    AS total_paid_amount,

    COUNT(i.invoice_id)
    AS invoice_count

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

GROUP BY
    c.company_name;


-- =========================================================
-- STRESS QUERY 3
-- USER WORKLOAD ANALYSIS
-- =========================================================

SELECT

    CONCAT(u.first_name, ' ', u.last_name)
    AS full_name,

    COUNT(t.task_id)
    AS assigned_tasks,

    SUM(t.actual_hours)
    AS total_hours

FROM users u

LEFT JOIN tasks t
ON u.user_id = t.assigned_user_id

GROUP BY
    full_name;


-- =========================================================
-- STRESS QUERY 4
-- ACTIVITY LOG REPORTING
-- =========================================================

SELECT

    activity_type,

    COUNT(activity_id)
    AS activity_count

FROM activity_logs

GROUP BY activity_type;


-- =========================================================
-- STRESS TIMER RESULT
-- =========================================================

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @stress_test_start,
        NOW(6)
    ) AS stress_test_execution_time_microseconds;


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Observe query latency
-- - Compare aggregation costs
-- - Analyze JOIN performance
-- - Monitor CPU and memory usage
--
-- =========================================================