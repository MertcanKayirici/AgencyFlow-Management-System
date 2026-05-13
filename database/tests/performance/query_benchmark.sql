-- =========================================================
-- TEST: QUERY BENCHMARK
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Measures execution performance of high-frequency
-- database operations inside the AgencyFlow system.
--
-- This benchmark helps evaluate:
-- - query execution speed
-- - reporting scalability
-- - workload handling
-- - index efficiency
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - workflow queries
-- - financial queries
-- - aggregation queries
-- - dashboard operations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Performance benchmarking
-- - Scalability testing
-- - Production-readiness analysis
-- - Optimization support
--
-- =========================================================


-- =========================================================
-- BENCHMARK 1
-- ACTIVE PROJECT QUERY
-- =========================================================

SET @benchmark_start = NOW(6);

SELECT

    p.project_id,

    p.project_name,

    c.company_name,

    p.project_status

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

WHERE p.project_status = 'In Progress';

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @benchmark_start,
        NOW(6)
    ) AS active_project_query_time_microseconds;


-- =========================================================
-- BENCHMARK 2
-- TASK WORKLOAD QUERY
-- =========================================================

SET @benchmark_start = NOW(6);

SELECT

    assigned_user_id,

    COUNT(task_id)
    AS total_tasks

FROM tasks

GROUP BY assigned_user_id;

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @benchmark_start,
        NOW(6)
    ) AS workload_query_time_microseconds;


-- =========================================================
-- BENCHMARK 3
-- FINANCIAL SUMMARY QUERY
-- =========================================================

SET @benchmark_start = NOW(6);

SELECT

    SUM(total_amount)
    AS total_invoice_amount,

    SUM(paid_amount)
    AS total_paid_amount

FROM invoices;

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @benchmark_start,
        NOW(6)
    ) AS financial_query_time_microseconds;


-- =========================================================
-- BENCHMARK 4
-- PAYMENT REPORT QUERY
-- =========================================================

SET @benchmark_start = NOW(6);

SELECT

    p.payment_reference,

    i.invoice_number,

    p.payment_amount

FROM payments p

INNER JOIN invoices i
ON p.invoice_id = i.invoice_id;

SELECT

    TIMESTAMPDIFF(
        MICROSECOND,
        @benchmark_start,
        NOW(6)
    ) AS payment_report_query_time_microseconds;


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Compare benchmark results
-- - Detect slow query growth
-- - Evaluate index effectiveness
-- - Test scalability with heavy seeds
--
-- =========================================================