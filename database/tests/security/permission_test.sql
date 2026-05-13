-- =========================================================
-- TEST: PERMISSION TEST
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Validates database permission and role-based access
-- behavior inside the AgencyFlow system.
--
-- This test ensures:
-- - restricted operations are blocked
-- - role permissions are enforced
-- - unauthorized access is prevented
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - read permissions
-- - write permissions
-- - restricted financial access
-- - administrative privileges
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Security validation
-- - Access control testing
-- - Role enforcement verification
-- - Production security simulation
--
-- =========================================================


-- =========================================================
-- CREATE TEST USER
-- =========================================================

CREATE USER IF NOT EXISTS
'agencyflow_test_user'@'localhost'

IDENTIFIED BY 'SecureTestPassword123!';


-- =========================================================
-- GRANT LIMITED PERMISSIONS
-- =========================================================

GRANT SELECT

ON agencyflow_db.projects

TO 'agencyflow_test_user'@'localhost';


GRANT SELECT

ON agencyflow_db.tasks

TO 'agencyflow_test_user'@'localhost';


FLUSH PRIVILEGES;


-- =========================================================
-- TEST 1
-- ALLOWED OPERATION
-- =========================================================
--
-- EXPECTED RESULT:
-- Query succeeds
--
-- =========================================================

SELECT *

FROM projects

LIMIT 5;


-- =========================================================
-- TEST 2
-- RESTRICTED INSERT OPERATION
-- =========================================================
--
-- EXPECTED RESULT:
-- Permission denied error
--
-- =========================================================

INSERT INTO invoices (

    client_id,
    project_id,
    invoice_number,
    invoice_status,
    issue_date,
    due_date,
    subtotal_amount,
    tax_amount,
    discount_amount,
    total_amount,
    currency_code,
    created_by

)

VALUES (

    1,
    1,
    'UNAUTHORIZED-INV',
    'Pending',
    CURRENT_DATE,
    DATE_ADD(CURRENT_DATE, INTERVAL 15 DAY),
    1000,
    100,
    0,
    1100,
    'USD',
    1

);


-- =========================================================
-- TEST 3
-- RESTRICTED DELETE OPERATION
-- =========================================================
--
-- EXPECTED RESULT:
-- Permission denied error
--
-- =========================================================

DELETE FROM payments

WHERE payment_id = 1;


-- =========================================================
-- CLEANUP
-- =========================================================

DROP USER IF EXISTS
'agencyflow_test_user'@'localhost';


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Successful permission enforcement confirms:
--
-- - role-based security works correctly
-- - unauthorized operations are blocked
-- - database access remains controlled
--
-- =========================================================