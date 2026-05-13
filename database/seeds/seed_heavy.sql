-- =========================================================
-- SEED: HEAVY DATA
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Generates large-scale demo data for stress testing,
-- performance benchmarking, and scalability simulations.
--
-- This dataset is intended for:
-- - load testing
-- - benchmark analysis
-- - query optimization
-- - reporting stress tests
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Large relational datasets
-- - Performance-focused generation
-- - Reporting scalability testing
-- - High-volume workflow simulation
--
-- =========================================================


-- =========================================================
-- BULK CLIENT GENERATION
-- =========================================================

INSERT INTO clients (

    company_name,
    contact_person_name,
    email,
    country,
    city,
    is_active

)

SELECT

    CONCAT('Client Company ', seq),

    CONCAT('Contact Person ', seq),

    CONCAT('client', seq, '@agencyflowdemo.com'),

    'USA',

    'New York',

    TRUE

FROM (

    SELECT 1 AS seq
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10

) numbers;


-- =========================================================
-- BULK PROJECT GENERATION
-- =========================================================

INSERT INTO projects (

    client_id,
    project_name,
    project_code,
    project_description,
    project_status,
    priority_level,
    start_date,
    due_date,
    estimated_budget,
    actual_cost,
    progress_percentage,
    is_active,
    created_by

)

SELECT

    client_id,

    CONCAT('Enterprise Project ', client_id),

    CONCAT('PRJ-', client_id),

    'Performance testing project dataset.',

    'In Progress',

    'High',

    CURRENT_DATE,

    DATE_ADD(CURRENT_DATE, INTERVAL 90 DAY),

    50000,

    15000,

    35,

    TRUE,

    1

FROM clients

WHERE client_id >= 3;


-- =========================================================
-- BULK TASK GENERATION
-- =========================================================

INSERT INTO tasks (

    project_id,
    assigned_user_id,
    task_status_id,
    priority_id,
    task_title,
    task_description,
    task_code,
    start_date,
    due_date,
    estimated_hours,
    actual_hours,
    progress_percentage,
    is_billable,
    is_active,
    created_by

)

SELECT

    p.project_id,

    3,

    2,

    3,

    CONCAT('Generated Task ', p.project_id),

    'Heavy workload simulation task.',

    CONCAT('TASK-', p.project_id),

    CURRENT_DATE,

    DATE_ADD(CURRENT_DATE, INTERVAL 30 DAY),

    40,

    20,

    50,

    TRUE,

    TRUE,

    1

FROM projects p;


-- =========================================================
-- BULK INVOICE GENERATION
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
    paid_amount,
    currency_code,
    is_paid,
    created_by

)

SELECT

    p.client_id,

    p.project_id,

    CONCAT('INV-', p.project_id),

    'Pending',

    CURRENT_DATE,

    DATE_ADD(CURRENT_DATE, INTERVAL 15 DAY),

    10000,

    2000,

    0,

    12000,

    0,

    'USD',

    FALSE,

    4

FROM projects p;


-- =========================================================
-- BULK PAYMENT GENERATION
-- =========================================================

INSERT INTO payments (

    invoice_id,
    payment_reference,
    payment_method,
    payment_status,
    payment_amount,
    currency_code,
    transaction_fee,
    payment_date,
    is_active,
    created_by

)

SELECT

    i.invoice_id,

    CONCAT('PAY-', i.invoice_id),

    'Bank Transfer',

    'Completed',

    5000,

    'USD',

    25,

    NOW(),

    TRUE,

    4

FROM invoices i;