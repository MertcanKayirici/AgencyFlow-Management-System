-- =========================================================
-- SEED: DEMO DATA
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Inserts realistic demo data for reporting, dashboard,
-- workflow, and financial system demonstrations.
--
-- This dataset is intended for:
-- - demo environments
-- - reporting validation
-- - UI/dashboard testing
-- - realistic workflow simulation
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Realistic business scenarios
-- - Relational consistency
-- - Reporting compatibility
-- - Financial workflow support
--
-- =========================================================


-- =========================================================
-- PROJECTS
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
    created_by

)

VALUES

(
    1,
    'Enterprise CRM Platform',
    'CRM-2026-001',
    'Custom enterprise customer relationship platform.',
    'In Progress',
    'High',
    '2026-01-10',
    '2026-08-15',
    85000,
    42000,
    55,
    1
),

(
    2,
    'Agency Analytics Dashboard',
    'DASH-2026-002',
    'Business intelligence and analytics dashboard.',
    'In Progress',
    'Critical',
    '2026-02-01',
    '2026-09-20',
    120000,
    70000,
    68,
    2
);


-- =========================================================
-- TASKS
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
    created_by

)

VALUES

(
    1,
    3,
    2,
    3,
    'Authentication Module',
    'Develop JWT authentication system.',
    'TASK-AUTH-001',
    '2026-01-15',
    '2026-02-20',
    60,
    48,
    80,
    TRUE,
    2
),

(
    1,
    3,
    1,
    4,
    'Audit Logging System',
    'Implement enterprise audit logging.',
    'TASK-AUDIT-002',
    '2026-02-10',
    '2026-03-15',
    45,
    20,
    40,
    TRUE,
    2
),

(
    2,
    3,
    2,
    4,
    'Financial Dashboard',
    'Create advanced financial analytics dashboard.',
    'TASK-FIN-003',
    '2026-03-01',
    '2026-04-01',
    75,
    65,
    85,
    TRUE,
    1
);


-- =========================================================
-- INVOICES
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
    invoice_notes,
    is_paid,
    created_by

)

VALUES

(
    1,
    1,
    'INV-2026-001',
    'Pending',
    '2026-03-01',
    '2026-03-20',
    25000,
    5000,
    0,
    30000,
    15000,
    'USD',
    'Initial CRM project invoice.',
    FALSE,
    4
),

(
    2,
    2,
    'INV-2026-002',
    'Paid',
    '2026-03-05',
    '2026-03-25',
    40000,
    8000,
    2000,
    46000,
    46000,
    'USD',
    'Analytics dashboard payment.',
    TRUE,
    4
);


-- =========================================================
-- PAYMENTS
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
    created_by

)

VALUES

(
    1,
    'PAY-2026-001',
    'Bank Transfer',
    'Completed',
    15000,
    'USD',
    50,
    NOW(),
    4
),

(
    2,
    'PAY-2026-002',
    'Credit Card',
    'Completed',
    46000,
    'USD',
    100,
    NOW(),
    4
);