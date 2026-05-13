-- =========================================================
-- SCRIPT: BENCHMARK
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Executes centralized benchmark operations across the
-- AgencyFlow database architecture.
--
-- This script helps evaluate:
-- - query performance
-- - reporting scalability
-- - financial aggregation speed
-- - workflow query efficiency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized benchmark execution
-- - Performance analysis support
-- - Scalability monitoring
-- - Optimization workflow integration
--
-- =========================================================


-- =========================================================
-- BENCHMARK START
-- =========================================================

SET @benchmark_start = NOW(6);


-- =========================================================
-- WORKFLOW REPORT BENCHMARK
-- =========================================================

SELECT

    p.project_name,

    COUNT(t.task_id)
    AS total_tasks,

    AVG(t.progress_percentage)
    AS average_progress

FROM projects p

LEFT JOIN tasks t
ON p.project_id = t.project_id

GROUP BY p.project_name;


-- =========================================================
-- FINANCIAL REPORT BENCHMARK
-- =========================================================

SELECT

    c.company_name,

    SUM(i.total_amount)
    AS invoice_total,

    SUM(i.paid_amount)
    AS paid_total

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

GROUP BY c.company_name;


-- =========================================================
-- ACTIVITY LOG BENCHMARK
-- =========================================================

SELECT

    activity_type,

    COUNT(activity_id)
    AS total_activities

FROM activity_logs

GROUP BY activity_type;


-- =========================================================
-- BENCHMARK RESULT
-- =========================================================

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @benchmark_start,
        NOW(6)
    ) AS benchmark_execution_time_microseconds;


-- =========================================================
-- SCRIPT COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Compare benchmark execution times
-- - Monitor scalability growth
-- - Evaluate index performance
--
-- =========================================================