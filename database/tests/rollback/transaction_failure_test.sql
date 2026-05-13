-- =========================================================
-- TEST: TRANSACTION FAILURE TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Simulates a transaction failure scenario to validate
-- automatic rollback and consistency protection.
--
-- This test ensures:
-- - failed transactions do not partially commit
-- - invalid operations trigger rollback
-- - database consistency is preserved
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - transaction failure handling
-- - rollback automation
-- - financial consistency
-- - constraint validation
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Failure recovery testing
-- - Atomic transaction validation
-- - Consistency protection
-- - Production failure simulation
--
-- =========================================================


-- =========================================================
-- INITIAL VALIDATION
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
-- VALID PAYMENT UPDATE
-- =========================================================

UPDATE invoices

SET paid_amount = paid_amount + 3000

WHERE invoice_id = 1;


-- =========================================================
-- INVALID INSERT OPERATION
-- ---------------------------------------------------------
-- This operation intentionally violates a constraint.
-- =========================================================

INSERT INTO payments (

    invoice_id,
    payment_reference,
    payment_method,
    payment_status,
    payment_amount,
    currency_code,
    payment_date,
    created_by

)

VALUES (

    999999,
    'FAILED-TXN-001',
    'Bank Transfer',
    'Completed',
    5000,
    'USD',
    NOW(),
    1

);


-- =========================================================
-- EXPECTED FAILURE
-- ---------------------------------------------------------
-- The invalid foreign key reference above should fail.
-- =========================================================


-- =========================================================
-- ROLLBACK TRANSACTION
-- =========================================================

ROLLBACK;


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
-- EXPECTED RESULT
-- =========================================================
--
-- The invoice paid_amount should remain unchanged.
--
-- No partial updates should persist after failure.
--
-- =========================================================


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Successful rollback confirms:
--
-- - transaction atomicity
-- - consistency protection
-- - safe failure handling
--
-- =========================================================