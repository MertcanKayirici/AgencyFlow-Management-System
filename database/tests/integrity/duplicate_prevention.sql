-- =========================================================
-- TEST: DUPLICATE PREVENTION
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Validates duplicate prevention mechanisms across the
-- AgencyFlow database architecture.
--
-- This test ensures:
-- - unique constraints work correctly
-- - duplicate business records are prevented
-- - identity consistency is maintained
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - duplicate user emails
-- - duplicate invoice numbers
-- - duplicate project codes
-- - duplicate payment references
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Data uniqueness validation
-- - Business rule enforcement
-- - Identity consistency protection
-- - Operational reliability testing
--
-- =========================================================


-- =========================================================
-- TEST 1
-- DUPLICATE USER EMAIL
-- =========================================================

-- EXPECTED RESULT:
-- Unique constraint violation

INSERT INTO users (

    role_id,
    first_name,
    last_name,
    email,
    password_hash

)

VALUES (

    1,
    'Duplicate',
    'User',
    'admin@agencyflow.com',
    'duplicate_hash'

);


-- =========================================================
-- TEST 2
-- DUPLICATE PROJECT CODE
-- =========================================================

-- EXPECTED RESULT:
-- Unique constraint violation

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

    1,
    'Duplicate Project',
    'CRM-2026-001',
    'Pending',
    'High',
    CURRENT_DATE,
    10000,
    1

);


-- =========================================================
-- TEST 3
-- DUPLICATE INVOICE NUMBER
-- =========================================================

-- EXPECTED RESULT:
-- Unique constraint violation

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
    'INV-2026-001',
    'Pending',
    CURRENT_DATE,
    DATE_ADD(CURRENT_DATE, INTERVAL 15 DAY),
    5000,
    500,
    0,
    5500,
    'USD',
    1

);


-- =========================================================
-- TEST 4
-- DUPLICATE PAYMENT REFERENCE
-- =========================================================

-- EXPECTED RESULT:
-- Unique constraint violation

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

    1,
    'PAY-2026-001',
    'Bank Transfer',
    'Completed',
    2500,
    'USD',
    NOW(),
    1

);


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Successful failures confirm:
-- - uniqueness enforcement
-- - duplicate prevention
-- - business identity consistency
--
-- =========================================================