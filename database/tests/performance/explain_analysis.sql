-- =========================================================
-- TEST: EXPLAIN ANALYSIS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Uses EXPLAIN plans to analyze query execution behavior
-- and index utilization inside the AgencyFlow system.
--
-- This test helps identify:
-- - full table scans
-- - missing indexes
-- - inefficient joins
-- - expensive sorting operations
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - workflow reporting queries
-- - financial aggregation queries
-- - workload analysis queries
-- - dashboard filtering operations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Query plan inspection
-- - Index validation
-- - Performance optimization support
-- - Scalability analysis
--
-- =========================================================


-- =========================================================
-- ANALYSIS 1
-- ACTIVE PROJECT REPORT
-- =========================================================

EXPLAIN

SELECT

    p.project_id,

    p.project_name,

    c.company_name,

    p.project_status,

    p.due_date

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

WHERE
    p.project_status = 'In Progress'

ORDER BY
    p.due_date ASC;


-- =========================================================
-- ANALYSIS 2
-- TASK WORKLOAD REPORT
-- =========================================================

EXPLAIN

SELECT

    t.task_id,

    t.task_title,

    CONCAT(u.first_name, ' ', u.last_name)
    AS assigned_user,

    ts.status_name,

    pr.priority_name

FROM tasks t

INNER JOIN users u
ON t.assigned_user_id = u.user_id

INNER JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

INNER JOIN priorities pr
ON t.priority_id = pr.priority_id

WHERE
    ts.is_closed_status = FALSE

ORDER BY
    t.due_date ASC;


-- =========================================================
-- ANALYSIS 3
-- FINANCIAL REPORT QUERY
-- =========================================================

EXPLAIN

SELECT

    i.invoice_number,

    c.company_name,

    i.total_amount,

    i.paid_amount

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

WHERE
    i.is_paid = FALSE

ORDER BY
    i.due_date ASC;


-- =========================================================
-- ANALYSIS 4
-- PAYMENT LOOKUP QUERY
-- =========================================================

EXPLAIN

SELECT

    p.payment_reference,

    p.payment_amount,

    p.payment_method,

    i.invoice_number

FROM payments p

INNER JOIN invoices i
ON p.invoice_id = i.invoice_id

WHERE
    p.payment_status = 'Completed'

ORDER BY
    p.payment_date DESC;


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Recommended checks:
--
-- - key column usage
-- - possible_keys analysis
-- - rows scanned
-- - Extra column warnings
--
-- =========================================================