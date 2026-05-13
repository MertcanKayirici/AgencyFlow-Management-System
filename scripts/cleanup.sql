-- =========================================================
-- SCRIPT: CLEANUP
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Removes generated test and temporary development data
-- from the AgencyFlow database environment.
--
-- This script helps maintain:
-- - clean development environments
-- - repeatable benchmark workflows
-- - controlled testing datasets
-- - stable local environments
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Safe cleanup operations
-- - Referential integrity awareness
-- - Development environment support
-- - Benchmark reset compatibility
--
-- =========================================================


-- =========================================================
-- DISABLE FOREIGN KEY CHECKS
-- =========================================================

SET FOREIGN_KEY_CHECKS = 0;


-- =========================================================
-- REMOVE STRESS TEST TASKS
-- =========================================================

DELETE FROM tasks

WHERE task_code LIKE 'STRESS-TASK-%';


-- =========================================================
-- REMOVE GENERATED PAYMENTS
-- =========================================================

DELETE FROM payments

WHERE payment_reference LIKE 'PAY-%';


-- =========================================================
-- REMOVE GENERATED INVOICES
-- =========================================================

DELETE FROM invoices

WHERE invoice_number LIKE 'INV-%';


-- =========================================================
-- REMOVE GENERATED PROJECTS
-- =========================================================

DELETE FROM projects

WHERE project_code LIKE 'PRJ-%';


-- =========================================================
-- REMOVE GENERATED CLIENTS
-- =========================================================

DELETE FROM clients

WHERE email LIKE '%@agencyflowdemo.com';


-- =========================================================
-- REMOVE GENERATED ACTIVITY LOGS
-- =========================================================

DELETE FROM activity_logs

WHERE activity_description LIKE '%Generated%';


-- =========================================================
-- ENABLE FOREIGN KEY CHECKS
-- =========================================================

SET FOREIGN_KEY_CHECKS = 1;


-- =========================================================
-- CLEANUP VALIDATION
-- =========================================================

SELECT

    COUNT(*) AS remaining_generated_projects

FROM projects

WHERE project_code LIKE 'PRJ-%';


-- =========================================================
-- SCRIPT COMPLETED
-- =========================================================
--
-- Suggested usage:
--
-- - Run after stress tests
-- - Run before new benchmarks
-- - Use during local environment resets
--
-- =========================================================