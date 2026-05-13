-- =========================================================
-- TEST: INVALID ACCESS TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Simulates invalid and unauthorized database access
-- attempts to validate security protections.
--
-- This test helps ensure:
-- - invalid access attempts fail
-- - sensitive operations remain protected
-- - database security policies are enforced
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - invalid authentication
-- - restricted financial access
-- - unauthorized schema operations
-- - invalid object access
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Security validation
-- - Access control enforcement
-- - Attack surface simulation
-- - Database hardening verification
--
-- =========================================================


-- =========================================================
-- TEST 1
-- INVALID DATABASE ACCESS
-- =========================================================
--
-- EXPECTED RESULT:
-- Access denied or database does not exist
--
-- =========================================================

USE unauthorized_database;


-- =========================================================
-- TEST 2
-- INVALID TABLE ACCESS
-- =========================================================
--
-- EXPECTED RESULT:
-- Table does not exist error
--
-- =========================================================

SELECT *

FROM secret_financial_records;


-- =========================================================
-- TEST 3
-- UNAUTHORIZED DROP ATTEMPT
-- =========================================================
--
-- EXPECTED RESULT:
-- Permission denied error
--
-- =========================================================

DROP TABLE invoices;


-- =========================================================
-- TEST 4
-- INVALID COLUMN ACCESS
-- =========================================================
--
-- EXPECTED RESULT:
-- Unknown column error
--
-- =========================================================

SELECT

    admin_master_password

FROM users;


-- =========================================================
-- TEST 5
-- INVALID PROCEDURE EXECUTION
-- =========================================================
--
-- EXPECTED RESULT:
-- Procedure does not exist error
--
-- =========================================================

CALL sp_unauthorized_financial_transfer();


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Successful failures confirm:
--
-- - invalid access is blocked
-- - schema protection works correctly
-- - unauthorized operations fail safely
--
-- =========================================================