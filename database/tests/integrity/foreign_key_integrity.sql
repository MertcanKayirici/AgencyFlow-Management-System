-- =========================================================
-- TEST: FOREIGN KEY INTEGRITY
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Validates foreign key integrity rules across the
-- AgencyFlow relational database architecture.
--
-- This test ensures:
-- - orphan records cannot exist
-- - invalid relational inserts fail
-- - database relationships remain consistent
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - users -> roles
-- - projects -> clients
-- - tasks -> projects
-- - invoices -> projects
-- - payments -> invoices
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Referential integrity validation
-- - Relationship consistency checks
-- - Database reliability testing
--
-- =========================================================


-- =========================================================
-- TEST 1
-- INVALID USER ROLE REFERENCE
-- =========================================================

-- EXPECTED RESULT:
-- Foreign key constraint error

INSERT INTO users (

    role_id,
    first_name,
    last_name,
    email,
    password_hash

)

VALUES (

    9999,
    'Invalid',
    'Role',
    'invalidrole@test.com',
    'invalid_hash'

);


-- =========================================================
-- TEST 2
-- INVALID PROJECT CLIENT REFERENCE
-- =========================================================

-- EXPECTED RESULT:
-- Foreign key constraint error

INSERT INTO projects (

    client_id,
    project_name,
    project_code,
    project_status,
    priority_level,
    start_date,
    estimated_budget,
    created_by

)

VALUES (

    9999,
    'Broken Project',
    'BROKEN-001',
    'Pending',
    'High',
    CURRENT_DATE,
    5000,
    1

);


-- =========================================================
-- TEST 3
-- INVALID TASK PROJECT REFERENCE
-- =========================================================

-- EXPECTED RESULT:
-- Foreign key constraint error

INSERT INTO tasks (

    project_id,
    assigned_user_id,
    task_status_id,
    priority_id,
    task_title,
    task_code,
    start_date,
    estimated_hours,
    created_by

)

VALUES (

    9999,
    1,
    1,
    1,
    'Broken Task',
    'BROKEN-TASK',
    CURRENT_DATE,
    10,
    1

);


-- =========================================================
-- TEST 4
-- INVALID PAYMENT INVOICE REFERENCE
-- =========================================================

-- EXPECTED RESULT:
-- Foreign key constraint error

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

    9999,
    'INVALID-PAYMENT',
    'Bank Transfer',
    'Completed',
    1000,
    'USD',
    NOW(),
    1

);


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- All invalid relational operations above should fail.
--
-- Successful failures confirm:
-- - foreign key enforcement
-- - relational integrity
-- - database consistency
--
-- =========================================================