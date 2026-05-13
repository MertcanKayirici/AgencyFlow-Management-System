-- =========================================================
-- TEST: TRANSACTION RACE CONDITION
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Simulates concurrent transaction scenarios to test
-- transactional consistency and race condition handling.
--
-- This test helps identify:
-- - concurrent update conflicts
-- - lost update problems
-- - transaction isolation issues
-- - locking behavior
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - invoice payment updates
-- - concurrent balance modifications
-- - simultaneous workflow operations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Concurrency testing
-- - Transaction safety validation
-- - Financial consistency protection
-- - Multi-user simulation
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

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id = 1

FOR UPDATE;


UPDATE invoices

SET paid_amount = paid_amount + 5000

WHERE invoice_id = 1;


-- WAIT BEFORE COMMIT
-- Simulate long-running transaction

SELECT SLEEP(10);

COMMIT;


-- =========================================================
-- SESSION B
-- =========================================================
--
-- Run this block simultaneously in TERMINAL / SESSION B
--
-- =========================================================

START TRANSACTION;

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id = 1

FOR UPDATE;


UPDATE invoices

SET paid_amount = paid_amount + 7000

WHERE invoice_id = 1;

COMMIT;


-- =========================================================
-- FINAL VALIDATION
-- =========================================================

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id = 1;


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Expected behavior:
--
-- - Session B waits for Session A lock release
-- - No lost updates occur
-- - Invoice balance remains consistent
--
-- =========================================================