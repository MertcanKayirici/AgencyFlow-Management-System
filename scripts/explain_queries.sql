-- =========================================================
-- SCRIPT: EXPLAIN QUERIES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Executes EXPLAIN analysis on critical AgencyFlow
-- queries to inspect execution plans and optimizer behavior.
--
-- This script helps identify:
-- - inefficient joins
-- - missing index usage
-- - sorting bottlenecks
-- - query execution costs
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Query optimization support
-- - Performance diagnostics
-- - Scalability analysis
-- - Database tuning workflow
--
-- =========================================================


-- =========================================================
-- EXPLAIN: ACTIVE PROJECT REPORT
-- =========================================================

EXPLAIN

SELECT

    p.project_name,

    c.company_name,

    p.project_status,

    p.progress_percentage

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

WHERE p.project_status = 'In Progress';


-- =========================================================
-- EXPLAIN: TASK WORKLOAD REPORT
-- =========================================================

EXPLAIN

SELECT

    CONCAT(u.first_name, ' ', u.last_name)
    AS full_name,

    COUNT(t.task_id)
    AS total_tasks

FROM users u

LEFT JOIN tasks t
ON u.user_id = t.assigned_user_id

GROUP BY full_name;


-- =========================================================
-- EXPLAIN: FINANCIAL REPORT QUERY
-- =========================================================

EXPLAIN

SELECT

    i.invoice_number,

    i.total_amount,

    i.paid_amount,

    c.company_name

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

WHERE i.is_paid = FALSE;


-- =========================================================
-- EXPLAIN: PAYMENT LOOKUP QUERY
-- =========================================================

EXPLAIN

SELECT

    p.payment_reference,

    p.payment_amount,

    i.invoice_number

FROM payments p

INNER JOIN invoices i
ON p.invoice_id = i.invoice_id

WHERE p.payment_status = 'Completed';


-- =========================================================
-- EXPLAIN: ACTIVITY LOG QUERY
-- =========================================================

EXPLAIN

SELECT

    activity_type,

    COUNT(activity_id)

FROM activity_logs

GROUP BY activity_type;


-- =========================================================
-- SCRIPT COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Review possible_keys
-- - Analyze rows scanned
-- - Detect filesort operations
-- - Validate index usage
--
-- =========================================================