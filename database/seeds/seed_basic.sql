-- =========================================================
-- SEED: BASIC DATA
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Inserts minimal development and testing data required
-- for the AgencyFlow system.
--
-- This dataset is intended for:
-- - local development
-- - initial testing
-- - basic workflow validation
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lightweight setup
-- - Minimal relational dependencies
-- - Quick initialization support
--
-- =========================================================


-- =========================================================
-- ROLES
-- =========================================================

INSERT INTO roles (
    role_name,
    role_description
)

VALUES

(
    'Super Admin',
    'Full system access.'
),

(
    'Project Manager',
    'Manages projects and workflows.'
),

(
    'Developer',
    'Handles development operations.'
),

(
    'Finance Manager',
    'Responsible for financial operations.'
),

(
    'Client',
    'External client access.'
);


-- =========================================================
-- USERS
-- =========================================================

INSERT INTO users (

    role_id,
    first_name,
    last_name,
    email,
    password_hash

)

VALUES

(
    1,
    'Michael',
    'Anderson',
    'admin@agencyflow.com',
    'hashed_admin_password'
),

(
    2,
    'Sarah',
    'Mitchell',
    'pm@agencyflow.com',
    'hashed_pm_password'
),

(
    3,
    'Daniel',
    'Carter',
    'developer@agencyflow.com',
    'hashed_dev_password'
);


-- =========================================================
-- TASK STATUSES
-- =========================================================

INSERT INTO task_statuses (

    status_name,
    status_description,
    status_color,
    is_closed_status

)

VALUES

(
    'Pending',
    'Task is waiting to start.',
    '#f1c40f',
    FALSE
),

(
    'In Progress',
    'Task is actively being worked on.',
    '#3498db',
    FALSE
),

(
    'Completed',
    'Task has been completed.',
    '#2ecc71',
    TRUE
),

(
    'Cancelled',
    'Task has been cancelled.',
    '#e74c3c',
    TRUE
);


-- =========================================================
-- PRIORITIES
-- =========================================================

INSERT INTO priorities (

    priority_name,
    priority_description,
    priority_level,
    priority_color

)

VALUES

(
    'Low',
    'Low urgency tasks.',
    1,
    '#95a5a6'
),

(
    'Medium',
    'Standard priority tasks.',
    2,
    '#3498db'
),

(
    'High',
    'High priority tasks.',
    3,
    '#f39c12'
),

(
    'Critical',
    'Critical business tasks.',
    4,
    '#e74c3c'
);


-- =========================================================
-- CLIENTS
-- =========================================================

INSERT INTO clients (

    company_name,
    contact_person_name,
    email,
    country,
    city

)

VALUES

(
    'NovaTech Solutions',
    'Emma Wilson',
    'contact@novatech.com',
    'USA',
    'New York'
),

(
    'PixelForge Agency',
    'James Carter',
    'hello@pixelforge.com',
    'UK',
    'London'
);