-- =========================================================
-- TEST: ROLLBACK TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Validates transaction rollback behavior inside the
-- AgencyFlow financial subsystem.
--
-- This test ensures:
-- - failed transactions do not persist
-- - partial updates are reverted
-- - financial consistency is protected
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - transaction rollback
-- - failed financial operations
-- - payment consistency
-- - invoice integrity
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Transaction safety validation
-- - Financial integrity protection
-- - Rollback verification
-- - Failure recovery testing
--
-- =========================================================


-- =========================================================
-- INITIAL STATE CHECK
-- =========================================================

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id = 1;


-- =========================================================
-- START TRANSACTION
-- =========================================================

START TRANSACTION;


-- =========================================================
-- TEMPORARY PAYMENT UPDATE
-- =========================================================

UPDATE invoices

SET paid_amount = paid_amount + 5000

WHERE invoice_id = 1;


-- =========================================================
-- VALIDATE TEMPORARY STATE
-- =========================================================

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id = 1;


-- =========================================================
-- ROLLBACK TRANSACTION
-- =========================================================

ROLLBACK;


-- =========================================================
-- FINAL STATE VALIDATION
-- =========================================================

SELECT

    invoice_id,
    total_amount,
    paid_amount

FROM invoices

WHERE invoice_id = 1;


-- =========================================================
-- EXPECTED RESULT
-- =========================================================
--
-- The paid_amount value should return to its original
-- state after rollback execution.
--
-- No permanent changes should persist.
--
-- =========================================================


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Successful rollback confirms:
--
-- - transaction safety
-- - atomicity support
-- - financial consistency protection
--
-- =========================================================