-- =========================================================
-- TEST: DEADLOCK SIMULATION
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Simulates a database deadlock scenario to test locking,
-- transaction handling, and deadlock detection behavior.
--
-- This test helps evaluate:
-- - row-level locking behavior
-- - transaction conflicts
-- - deadlock detection mechanisms
-- - rollback safety
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - concurrent financial updates
-- - conflicting row locks
-- - transaction ordering issues
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Advanced concurrency testing
-- - Production scenario simulation
-- - Transaction conflict analysis
-- - Database reliability validation
--
-- =========================================================


-- =========================================================
-- SESSION A
-- =========================================================
--
-- Run this block in TERMINAL / SESSION A
--
-- =========================================================

START TRANSACTION;

UPDATE invoices

SET paid_amount = paid_amount + 1000

WHERE invoice_id = 1;


-- HOLD LOCK
SELECT SLEEP(5);


UPDATE invoices

SET paid_amount = paid_amount + 1000

WHERE invoice_id = 2;

COMMIT;


-- =========================================================
-- SESSION B
-- =========================================================
--
-- Run this block simultaneously in TERMINAL / SESSION B
--
-- =========================================================

START TRANSACTION;

UPDATE invoices

SET paid_amount = paid_amount + 2000

WHERE invoice_id = 2;


-- HOLD LOCK
SELECT SLEEP(5);


UPDATE invoices

SET paid_amount = paid_amount + 2000

WHERE invoice_id = 1;

COMMIT;


-- =========================================================
-- EXPECTED RESULT
-- =========================================================
--
-- MySQL should detect a deadlock and automatically
-- terminate one transaction.
--
-- Expected error example:
--
-- ERROR 1213 (40001):
-- Deadlock found when trying to get lock
--
-- =========================================================


-- =========================================================
-- FINAL VALIDATION
-- =========================================================

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id IN (1, 2);


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Successful deadlock detection confirms:
--
-- - locking mechanisms work correctly
-- - transactional consistency is protected
-- - rollback behavior functions properly
--
-- =========================================================