-- =========================================================
-- AGENCYFLOW MANAGEMENT SYSTEM
-- FULL INSTALL SCRIPT
-- =========================================================


-- =========================================================
-- DATABASE INITIALIZATION
-- =========================================================

DROP DATABASE IF EXISTS agencyflow_db;

CREATE DATABASE agencyflow_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE agencyflow_db;

SET FOREIGN_KEY_CHECKS = 0;


-- =========================================================
-- TABLE: roles
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores system role definitions used for authorization
-- and access management across the platform.
--
-- This table is part of the authentication domain.
--
-- Roles determine:
-- - user permissions
-- - access boundaries
-- - operational authority
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - Super Admin
-- - Project Manager
-- - Developer
-- - Finance Manager
-- - Client
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized role management
-- - Unique role naming
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE roles (

    role_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    role_name VARCHAR(100) NOT NULL UNIQUE,

    role_description TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_roles_role_name
ON roles(role_name);

CREATE INDEX idx_roles_is_active
ON roles(is_active);


-- =========================================================
-- TABLE: permissions
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores system permission definitions used for
-- authorization and role-based access control.
--
-- This table works together with:
-- - roles
-- - users
--
-- Permissions define:
-- - what actions can be performed
-- - what resources can be accessed
-- - operational boundaries inside the platform
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - create_project
-- - delete_invoice
-- - manage_users
-- - process_payment
-- - view_reports
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized permission management
-- - Unique permission identifiers
-- - RBAC-ready structure
-- - Audit-friendly architecture
--
-- =========================================================

CREATE TABLE permissions (

    permission_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    permission_name VARCHAR(150) NOT NULL UNIQUE,

    permission_description TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_permissions_permission_name
ON permissions(permission_name);

CREATE INDEX idx_permissions_is_active
ON permissions(is_active);


-- =========================================================
-- TABLE: users
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores system user accounts and authentication data.
--
-- This table is one of the core entities of the platform
-- and is connected to multiple domains including:
--
-- - authentication
-- - workflow
-- - finance
-- - notifications
-- - audit logging
--
-- Each user belongs to a role and may participate in:
-- - projects
-- - tasks
-- - financial operations
-- - activity tracking
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Role-based authorization support
-- - Unique email protection
-- - Audit tracking support
-- - Soft delete compatibility
-- - Scalable authentication structure
--
-- =========================================================

CREATE TABLE users (

    user_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    role_id BIGINT NOT NULL,

    first_name VARCHAR(100) NOT NULL,

    last_name VARCHAR(100) NOT NULL,

    full_name VARCHAR(200)
    GENERATED ALWAYS AS (
        CONCAT(first_name, ' ', last_name)
    ) STORED,

    email VARCHAR(255) NOT NULL UNIQUE,

    phone_number VARCHAR(30) UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    profile_image_url VARCHAR(500),

    last_login_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_users_role
    FOREIGN KEY (role_id)
    REFERENCES roles(role_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_users_role_id
ON users(role_id);

CREATE INDEX idx_users_email
ON users(email);

CREATE INDEX idx_users_is_active
ON users(is_active);

CREATE INDEX idx_users_created_at
ON users(created_at);


-- =========================================================
-- TABLE: clients
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores client and company information for the workflow
-- and financial management modules.
--
-- Clients may:
-- - own projects
-- - receive invoices
-- - make payments
-- - receive notifications
--
-- This table acts as one of the core business entities
-- inside the platform.
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized client management
-- - Unique email protection
-- - Business-oriented structure
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE clients (

    client_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    company_name VARCHAR(200) NOT NULL,

    contact_person_name VARCHAR(200) NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE,

    phone_number VARCHAR(30) UNIQUE,

    company_website VARCHAR(255),

    tax_number VARCHAR(100),

    country VARCHAR(100),

    city VARCHAR(100),

    address TEXT,

    notes TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_clients_company_name
ON clients(company_name);

CREATE INDEX idx_clients_email
ON clients(email);

CREATE INDEX idx_clients_country
ON clients(country);

CREATE INDEX idx_clients_is_active
ON clients(is_active);

CREATE INDEX idx_clients_created_at
ON clients(created_at);


-- =========================================================
-- TABLE: task_statuses
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores predefined task status definitions used by
-- the workflow management system.
--
-- This table centralizes task state management and helps
-- standardize workflow operations across the platform.
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - Pending
-- - In Progress
-- - Completed
-- - Cancelled
-- - Overdue
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lookup-table architecture
-- - Standardized workflow states
-- - Reporting compatibility
-- - Filtering optimization
--
-- =========================================================

CREATE TABLE task_statuses (

    task_status_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    status_name VARCHAR(100) NOT NULL UNIQUE,

    status_description TEXT,

    status_color VARCHAR(30),

    is_closed_status BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_task_statuses_status_name
ON task_statuses(status_name);

CREATE INDEX idx_task_statuses_is_closed_status
ON task_statuses(is_closed_status);

CREATE INDEX idx_task_statuses_is_active
ON task_statuses(is_active);


-- =========================================================
-- TABLE: priorities
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores predefined priority levels used by the
-- task and project management modules.
--
-- Priority definitions help standardize:
-- - task urgency
-- - workflow importance
-- - reporting analysis
-- - workload management
--
-- EXAMPLES
-- ---------------------------------------------------------
-- - Low
-- - Medium
-- - High
-- - Critical
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lookup-table architecture
-- - Standardized priority management
-- - Reporting compatibility
-- - Filtering optimization
--
-- =========================================================

CREATE TABLE priorities (

    priority_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    priority_name VARCHAR(100) NOT NULL UNIQUE,

    priority_description TEXT,

    priority_level INT NOT NULL,

    priority_color VARCHAR(30),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_priorities_priority_name
ON priorities(priority_name);

CREATE INDEX idx_priorities_priority_level
ON priorities(priority_level);

CREATE INDEX idx_priorities_is_active
ON priorities(is_active);


-- =========================================================
-- TABLE: projects
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores project records associated with clients and
-- workflow operations.
--
-- Projects are one of the central entities of the system
-- and connect multiple modules including:
--
-- - workflow
-- - finance
-- - reporting
-- - notifications
-- - audit logging
--
-- Each project belongs to a client and may contain:
-- - tasks
-- - invoices
-- - financial records
-- - activity logs
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Client-project relationship support
-- - Workflow lifecycle tracking
-- - Financial integration readiness
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE projects (

    project_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    client_id BIGINT NOT NULL,

    project_name VARCHAR(255) NOT NULL,

    project_code VARCHAR(100) NOT NULL UNIQUE,

    project_description TEXT,

    project_status VARCHAR(100) NOT NULL,

    priority_level VARCHAR(50),

    start_date DATE NOT NULL,

    due_date DATE,

    completed_at TIMESTAMP NULL DEFAULT NULL,

    estimated_budget DECIMAL(15,2),

    actual_cost DECIMAL(15,2) DEFAULT 0,

    progress_percentage INT DEFAULT 0,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_projects_client
    FOREIGN KEY (client_id)
    REFERENCES clients(client_id),

    CONSTRAINT fk_projects_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_projects_client_id
ON projects(client_id);

CREATE INDEX idx_projects_project_code
ON projects(project_code);

CREATE INDEX idx_projects_project_status
ON projects(project_status);

CREATE INDEX idx_projects_priority_level
ON projects(priority_level);

CREATE INDEX idx_projects_due_date
ON projects(due_date);

CREATE INDEX idx_projects_created_at
ON projects(created_at);

CREATE INDEX idx_projects_is_active
ON projects(is_active);


-- =========================================================
-- TABLE: tasks
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores workflow task records associated with projects,
-- users, and operational activities.
--
-- Tasks are one of the core workflow entities inside
-- the system and are heavily connected to:
--
-- - projects
-- - users
-- - task statuses
-- - priorities
-- - comments
-- - audit logs
--
-- Tasks are used to manage:
-- - operational workflows
-- - employee assignments
-- - project progress
-- - workload distribution
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow lifecycle tracking
-- - User assignment support
-- - Reporting compatibility
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE tasks (

    task_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    project_id BIGINT NOT NULL,

    assigned_user_id BIGINT NOT NULL,

    task_status_id BIGINT NOT NULL,

    priority_id BIGINT NOT NULL,

    task_title VARCHAR(255) NOT NULL,

    task_description TEXT,

    task_code VARCHAR(100) UNIQUE,

    start_date DATE,

    due_date DATE,

    completed_at TIMESTAMP NULL DEFAULT NULL,

    estimated_hours DECIMAL(10,2),

    actual_hours DECIMAL(10,2) DEFAULT 0,

    progress_percentage INT DEFAULT 0,

    is_billable BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id)
    REFERENCES projects(project_id),

    CONSTRAINT fk_tasks_assigned_user
    FOREIGN KEY (assigned_user_id)
    REFERENCES users(user_id),

    CONSTRAINT fk_tasks_status
    FOREIGN KEY (task_status_id)
    REFERENCES task_statuses(task_status_id),

    CONSTRAINT fk_tasks_priority
    FOREIGN KEY (priority_id)
    REFERENCES priorities(priority_id),

    CONSTRAINT fk_tasks_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_tasks_project_id
ON tasks(project_id);

CREATE INDEX idx_tasks_assigned_user_id
ON tasks(assigned_user_id);

CREATE INDEX idx_tasks_task_status_id
ON tasks(task_status_id);

CREATE INDEX idx_tasks_priority_id
ON tasks(priority_id);

CREATE INDEX idx_tasks_due_date
ON tasks(due_date);

CREATE INDEX idx_tasks_progress_percentage
ON tasks(progress_percentage);

CREATE INDEX idx_tasks_created_at
ON tasks(created_at);

CREATE INDEX idx_tasks_is_active
ON tasks(is_active);


-- =========================================================
-- TABLE: task_comments
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores task-related comments and discussion records.
--
-- This table enables communication and collaboration
-- between users inside the workflow system.
--
-- Comments may include:
-- - progress updates
-- - technical notes
-- - status explanations
-- - operational discussions
--
-- Each comment belongs to:
-- - a task
-- - a user
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Collaboration support
-- - Audit-friendly communication history
-- - User-task relationship tracking
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE task_comments (

    comment_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    task_id BIGINT NOT NULL,

    user_id BIGINT NOT NULL,

    comment_content TEXT NOT NULL,

    is_edited BOOLEAN NOT NULL DEFAULT FALSE,

    edited_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_task_comments_task
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id),

    CONSTRAINT fk_task_comments_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_task_comments_task_id
ON task_comments(task_id);

CREATE INDEX idx_task_comments_user_id
ON task_comments(user_id);

CREATE INDEX idx_task_comments_created_at
ON task_comments(created_at);

CREATE INDEX idx_task_comments_is_active
ON task_comments(is_active);


-- =========================================================
-- TABLE: invoices
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores invoice records generated for client projects.
--
-- Invoices are part of the financial management module
-- and are connected to:
--
-- - clients
-- - projects
-- - payments
-- - ledger transactions
-- - audit systems
--
-- This table is responsible for tracking:
-- - billing operations
-- - payment status
-- - due dates
-- - financial obligations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial consistency support
-- - Reporting compatibility
-- - Transaction-safe architecture
-- - Audit support
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE invoices (

    invoice_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    client_id BIGINT NOT NULL,

    project_id BIGINT NOT NULL,

    invoice_number VARCHAR(100) NOT NULL UNIQUE,

    invoice_status VARCHAR(100) NOT NULL,

    issue_date DATE NOT NULL,

    due_date DATE NOT NULL,

    subtotal_amount DECIMAL(15,2) NOT NULL,

    tax_amount DECIMAL(15,2) DEFAULT 0,

    discount_amount DECIMAL(15,2) DEFAULT 0,

    total_amount DECIMAL(15,2) NOT NULL,

    paid_amount DECIMAL(15,2) DEFAULT 0,

    currency_code VARCHAR(10) DEFAULT 'USD',

    invoice_notes TEXT,

    is_paid BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id)
    REFERENCES clients(client_id),

    CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id)
    REFERENCES projects(project_id),

    CONSTRAINT fk_invoices_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_invoices_client_id
ON invoices(client_id);

CREATE INDEX idx_invoices_project_id
ON invoices(project_id);

CREATE INDEX idx_invoices_invoice_number
ON invoices(invoice_number);

CREATE INDEX idx_invoices_invoice_status
ON invoices(invoice_status);

CREATE INDEX idx_invoices_due_date
ON invoices(due_date);

CREATE INDEX idx_invoices_is_paid
ON invoices(is_paid);

CREATE INDEX idx_invoices_created_at
ON invoices(created_at);

CREATE INDEX idx_invoices_is_active
ON invoices(is_active);


-- =========================================================
-- TABLE: payments
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores payment transactions associated with invoices.
--
-- Payments are part of the financial subsystem and are
-- connected to:
--
-- - invoices
-- - ledger transactions
-- - account balances
-- - audit systems
--
-- This table is responsible for tracking:
-- - payment processing
-- - transaction references
-- - payment methods
-- - financial consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Transaction-safe structure
-- - Financial audit compatibility
-- - Payment traceability
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE payments (

    payment_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    invoice_id BIGINT NOT NULL,

    payment_reference VARCHAR(150) NOT NULL UNIQUE,

    payment_method VARCHAR(100) NOT NULL,

    payment_status VARCHAR(100) NOT NULL,

    payment_amount DECIMAL(15,2) NOT NULL,

    currency_code VARCHAR(10) DEFAULT 'USD',

    transaction_fee DECIMAL(15,2) DEFAULT 0,

    payment_date TIMESTAMP NOT NULL,

    external_transaction_id VARCHAR(255),

    payment_notes TEXT,

    is_refunded BOOLEAN NOT NULL DEFAULT FALSE,

    refunded_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_payments_invoice
    FOREIGN KEY (invoice_id)
    REFERENCES invoices(invoice_id),

    CONSTRAINT fk_payments_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_payments_invoice_id
ON payments(invoice_id);

CREATE INDEX idx_payments_payment_reference
ON payments(payment_reference);

CREATE INDEX idx_payments_payment_status
ON payments(payment_status);

CREATE INDEX idx_payments_payment_method
ON payments(payment_method);

CREATE INDEX idx_payments_payment_date
ON payments(payment_date);

CREATE INDEX idx_payments_is_refunded
ON payments(is_refunded);

CREATE INDEX idx_payments_created_at
ON payments(created_at);

CREATE INDEX idx_payments_is_active
ON payments(is_active);


-- =========================================================
-- TABLE: ledger_transactions
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores high-level financial transaction records used
-- by the accounting and financial tracking subsystem.
--
-- This table acts as the financial transaction header
-- layer and is connected to:
--
-- - payments
-- - ledger entries
-- - invoices
-- - audit systems
--
-- Ledger transactions are used to group financial
-- operations into traceable accounting units.
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial traceability
-- - Transaction grouping support
-- - Accounting-oriented structure
-- - Audit compatibility
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE ledger_transactions (

    ledger_transaction_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    payment_id BIGINT,

    invoice_id BIGINT,

    transaction_reference VARCHAR(150) NOT NULL UNIQUE,

    transaction_type VARCHAR(100) NOT NULL,

    transaction_status VARCHAR(100) NOT NULL,

    transaction_date TIMESTAMP NOT NULL,

    transaction_description TEXT,

    total_amount DECIMAL(15,2) NOT NULL,

    currency_code VARCHAR(10) DEFAULT 'USD',

    is_reconciled BOOLEAN NOT NULL DEFAULT FALSE,

    reconciled_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_ledger_transactions_payment
    FOREIGN KEY (payment_id)
    REFERENCES payments(payment_id),

    CONSTRAINT fk_ledger_transactions_invoice
    FOREIGN KEY (invoice_id)
    REFERENCES invoices(invoice_id),

    CONSTRAINT fk_ledger_transactions_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_ledger_transactions_payment_id
ON ledger_transactions(payment_id);

CREATE INDEX idx_ledger_transactions_invoice_id
ON ledger_transactions(invoice_id);

CREATE INDEX idx_ledger_transactions_reference
ON ledger_transactions(transaction_reference);

CREATE INDEX idx_ledger_transactions_type
ON ledger_transactions(transaction_type);

CREATE INDEX idx_ledger_transactions_status
ON ledger_transactions(transaction_status);

CREATE INDEX idx_ledger_transactions_date
ON ledger_transactions(transaction_date);

CREATE INDEX idx_ledger_transactions_is_reconciled
ON ledger_transactions(is_reconciled);

CREATE INDEX idx_ledger_transactions_created_at
ON ledger_transactions(created_at);

CREATE INDEX idx_ledger_transactions_is_active
ON ledger_transactions(is_active);


-- =========================================================
-- TABLE: ledger_entries
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores detailed accounting entries associated with
-- ledger transactions.
--
-- Each ledger transaction may contain multiple ledger
-- entries representing debit and credit movements.
--
-- This table is responsible for:
-- - transaction breakdowns
-- - financial movement tracking
-- - accounting traceability
-- - balance consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Accounting-oriented structure
-- - Financial consistency support
-- - Transaction traceability
-- - Audit compatibility
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE ledger_entries (

    ledger_entry_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    ledger_transaction_id BIGINT NOT NULL,

    entry_type VARCHAR(50) NOT NULL,

    account_name VARCHAR(150) NOT NULL,

    debit_amount DECIMAL(15,2) DEFAULT 0,

    credit_amount DECIMAL(15,2) DEFAULT 0,

    entry_description TEXT,

    entry_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_ledger_entries_transaction
    FOREIGN KEY (ledger_transaction_id)
    REFERENCES ledger_transactions(ledger_transaction_id),

    CONSTRAINT fk_ledger_entries_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_ledger_entries_transaction_id
ON ledger_entries(ledger_transaction_id);

CREATE INDEX idx_ledger_entries_entry_type
ON ledger_entries(entry_type);

CREATE INDEX idx_ledger_entries_account_name
ON ledger_entries(account_name);

CREATE INDEX idx_ledger_entries_entry_date
ON ledger_entries(entry_date);

CREATE INDEX idx_ledger_entries_created_at
ON ledger_entries(created_at);

CREATE INDEX idx_ledger_entries_is_active
ON ledger_entries(is_active);



-- =========================================================
-- TABLE: account_balances
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores calculated account balance information used by
-- the financial management subsystem.
--
-- This table is responsible for tracking:
-- - current balances
-- - financial summaries
-- - account-level calculations
-- - balance consistency
--
-- Account balances may be updated through:
-- - payments
-- - ledger transactions
-- - financial triggers
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial consistency support
-- - Fast balance lookup
-- - Reporting optimization
-- - Audit compatibility
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE account_balances (

    account_balance_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    account_name VARCHAR(150) NOT NULL UNIQUE,

    account_type VARCHAR(100) NOT NULL,

    current_balance DECIMAL(15,2) NOT NULL DEFAULT 0,

    currency_code VARCHAR(10) DEFAULT 'USD',

    last_transaction_at TIMESTAMP NULL DEFAULT NULL,

    balance_status VARCHAR(100),

    balance_notes TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_by BIGINT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_account_balances_created_by
    FOREIGN KEY (created_by)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_account_balances_account_type
ON account_balances(account_type);

CREATE INDEX idx_account_balances_balance_status
ON account_balances(balance_status);

CREATE INDEX idx_account_balances_last_transaction_at
ON account_balances(last_transaction_at);

CREATE INDEX idx_account_balances_created_at
ON account_balances(created_at);

CREATE INDEX idx_account_balances_is_active
ON account_balances(is_active);



-- =========================================================
-- TABLE: activity_logs
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores operational activity records generated by users
-- throughout the system.
--
-- This table is used to track:
-- - workflow operations
-- - project updates
-- - task activities
-- - financial actions
-- - user interactions
--
-- Activity logs help improve:
-- - traceability
-- - operational visibility
-- - debugging
-- - monitoring
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lightweight logging structure
-- - Audit-friendly architecture
-- - Reporting compatibility
-- - Scalable historical tracking
--
-- =========================================================

CREATE TABLE activity_logs (

    activity_log_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    user_id BIGINT,

    activity_type VARCHAR(150) NOT NULL,

    activity_action VARCHAR(150),

    entity_name VARCHAR(150),

    entity_id BIGINT,

    activity_description TEXT,

    ip_address VARCHAR(100),

    user_agent TEXT,

    activity_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_activity_logs_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_activity_logs_user_id
ON activity_logs(user_id);

CREATE INDEX idx_activity_logs_activity_type
ON activity_logs(activity_type);

CREATE INDEX idx_activity_logs_entity_name
ON activity_logs(entity_name);

CREATE INDEX idx_activity_logs_entity_id
ON activity_logs(entity_id);

CREATE INDEX idx_activity_logs_activity_timestamp
ON activity_logs(activity_timestamp);



-- =========================================================
-- TABLE: audit_logs
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores detailed audit records for sensitive and critical
-- system operations.
--
-- Unlike activity logs, audit logs focus on:
-- - security-sensitive changes
-- - data modification tracking
-- - before/after value monitoring
-- - compliance-oriented history
--
-- This table improves:
-- - traceability
-- - accountability
-- - debugging
-- - security analysis
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Immutable-style logging strategy
-- - Historical change tracking
-- - Security-focused structure
-- - Long-term audit support
--
-- =========================================================

CREATE TABLE audit_logs (

    audit_log_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    user_id BIGINT,

    entity_name VARCHAR(150) NOT NULL,

    entity_id BIGINT NOT NULL,

    operation_type VARCHAR(100) NOT NULL,

    old_values JSON,

    new_values JSON,

    change_summary TEXT,

    ip_address VARCHAR(100),

    user_agent TEXT,

    operation_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_logs_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_audit_logs_user_id
ON audit_logs(user_id);

CREATE INDEX idx_audit_logs_entity_name
ON audit_logs(entity_name);

CREATE INDEX idx_audit_logs_entity_id
ON audit_logs(entity_id);

CREATE INDEX idx_audit_logs_operation_type
ON audit_logs(operation_type);

CREATE INDEX idx_audit_logs_operation_timestamp
ON audit_logs(operation_timestamp);



-- =========================================================
-- TABLE: system_events
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores internal system-level events generated by
-- automated processes and infrastructure operations.
--
-- This table is used to track:
-- - background operations
-- - trigger executions
-- - scheduled processes
-- - automation events
-- - system warnings
-- - failure events
--
-- System events improve:
-- - monitoring
-- - observability
-- - debugging
-- - operational analysis
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Automation-focused logging
-- - Infrastructure visibility
-- - Lightweight event tracking
-- - Scalable event history
--
-- =========================================================

CREATE TABLE system_events (

    system_event_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    event_type VARCHAR(150) NOT NULL,

    event_source VARCHAR(150),

    event_status VARCHAR(100),

    severity_level VARCHAR(50),

    event_message TEXT NOT NULL,

    related_entity_name VARCHAR(150),

    related_entity_id BIGINT,

    event_metadata JSON,

    occurred_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    resolved_at TIMESTAMP NULL DEFAULT NULL,

    is_resolved BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_system_events_event_type
ON system_events(event_type);

CREATE INDEX idx_system_events_event_status
ON system_events(event_status);

CREATE INDEX idx_system_events_severity_level
ON system_events(severity_level);

CREATE INDEX idx_system_events_related_entity_name
ON system_events(related_entity_name);

CREATE INDEX idx_system_events_related_entity_id
ON system_events(related_entity_id);

CREATE INDEX idx_system_events_occurred_at
ON system_events(occurred_at);

CREATE INDEX idx_system_events_is_resolved
ON system_events(is_resolved);


-- =========================================================
-- TABLE: notifications
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores user notification records generated by system
-- events, workflow operations, and financial activities.
--
-- Notifications are used to inform users about:
-- - task assignments
-- - project updates
-- - payment events
-- - deadline reminders
-- - system alerts
--
-- This table supports:
-- - real-time notification systems
-- - dashboard alerts
-- - future messaging integrations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - User-centric notification tracking
-- - Read/unread state management
-- - Scalable notification architecture
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE notifications (

    notification_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    user_id BIGINT NOT NULL,

    notification_type VARCHAR(100) NOT NULL,

    notification_title VARCHAR(255) NOT NULL,

    notification_message TEXT NOT NULL,

    related_entity_name VARCHAR(150),

    related_entity_id BIGINT,

    is_read BOOLEAN NOT NULL DEFAULT FALSE,

    read_at TIMESTAMP NULL DEFAULT NULL,

    priority_level VARCHAR(50),

    delivery_status VARCHAR(100),

    expires_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_notifications_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_notifications_user_id
ON notifications(user_id);

CREATE INDEX idx_notifications_notification_type
ON notifications(notification_type);

CREATE INDEX idx_notifications_is_read
ON notifications(is_read);

CREATE INDEX idx_notifications_priority_level
ON notifications(priority_level);

CREATE INDEX idx_notifications_delivery_status
ON notifications(delivery_status);

CREATE INDEX idx_notifications_created_at
ON notifications(created_at);

CREATE INDEX idx_notifications_is_active
ON notifications(is_active);


-- =========================================================
-- TABLE: notification_queue
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores queued notification delivery records used for
-- asynchronous notification processing.
--
-- This table acts as a lightweight queue layer for:
-- - email notifications
-- - push notifications
-- - in-app alerts
-- - background delivery jobs
--
-- Queue-based processing improves:
-- - scalability
-- - delivery reliability
-- - asynchronous workflow support
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Queue-oriented architecture
-- - Retry support
-- - Delivery tracking
-- - Failure monitoring
-- - Scalable processing compatibility
--
-- =========================================================

CREATE TABLE notification_queue (

    queue_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    notification_id BIGINT NOT NULL,

    queue_status VARCHAR(100) NOT NULL,

    delivery_channel VARCHAR(100) NOT NULL,

    retry_count INT NOT NULL DEFAULT 0,

    max_retry_count INT NOT NULL DEFAULT 3,

    scheduled_at TIMESTAMP NULL DEFAULT NULL,

    processed_at TIMESTAMP NULL DEFAULT NULL,

    failed_at TIMESTAMP NULL DEFAULT NULL,

    failure_reason TEXT,

    processor_identifier VARCHAR(255),

    is_processed BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_notification_queue_notification
    FOREIGN KEY (notification_id)
    REFERENCES notifications(notification_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_notification_queue_notification_id
ON notification_queue(notification_id);

CREATE INDEX idx_notification_queue_queue_status
ON notification_queue(queue_status);

CREATE INDEX idx_notification_queue_delivery_channel
ON notification_queue(delivery_channel);

CREATE INDEX idx_notification_queue_is_processed
ON notification_queue(is_processed);

CREATE INDEX idx_notification_queue_scheduled_at
ON notification_queue(scheduled_at);

CREATE INDEX idx_notification_queue_created_at
ON notification_queue(created_at);


-- =========================================================
-- WORKFLOW CONSTRAINTS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines workflow-related integrity constraints used by
-- the project and task management subsystems.
--
-- These constraints help protect:
-- - workflow consistency
-- - valid task progress
-- - valid project timelines
-- - operational data accuracy
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Prevent invalid workflow states
-- - Enforce business logic at database level
-- - Improve reporting reliability
-- - Reduce inconsistent operational data
--
-- =========================================================


-- =========================================================
-- PROJECTS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE projects

ADD CONSTRAINT chk_projects_progress_percentage

CHECK (
    progress_percentage >= 0
    AND progress_percentage <= 100
);


ALTER TABLE projects

ADD CONSTRAINT chk_projects_budget

CHECK (
    estimated_budget >= 0
);


ALTER TABLE projects

ADD CONSTRAINT chk_projects_actual_cost

CHECK (
    actual_cost >= 0
);


ALTER TABLE projects

ADD CONSTRAINT chk_projects_dates

CHECK (
    due_date IS NULL
    OR due_date >= start_date
);


-- =========================================================
-- TASKS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_progress_percentage

CHECK (
    progress_percentage >= 0
    AND progress_percentage <= 100
);


ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_estimated_hours

CHECK (
    estimated_hours >= 0
);


ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_actual_hours

CHECK (
    actual_hours >= 0
);


ALTER TABLE tasks

ADD CONSTRAINT chk_tasks_dates

CHECK (
    due_date IS NULL
    OR due_date >= start_date
);


-- =========================================================
-- PRIORITIES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE priorities

ADD CONSTRAINT chk_priorities_priority_level

CHECK (
    priority_level >= 1
);


-- =========================================================
-- FINANCE CONSTRAINTS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines financial integrity constraints used by the
-- accounting and payment subsystems.
--
-- These constraints help protect:
-- - payment consistency
-- - invoice validity
-- - balance integrity
-- - financial accuracy
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Prevent invalid financial states
-- - Reduce inconsistent accounting data
-- - Improve transactional safety
-- - Enforce business rules at database level
--
-- =========================================================


-- =========================================================
-- PAYMENTS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE payments

ADD CONSTRAINT chk_payments_positive_amount

CHECK (
    payment_amount > 0
);


ALTER TABLE payments

ADD CONSTRAINT chk_payments_transaction_fee

CHECK (
    transaction_fee >= 0
);


-- =========================================================
-- INVOICES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_total_amount

CHECK (
    total_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_paid_amount

CHECK (
    paid_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_subtotal_amount

CHECK (
    subtotal_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_tax_amount

CHECK (
    tax_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_discount_amount

CHECK (
    discount_amount >= 0
);


-- =========================================================
-- ACCOUNT BALANCES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE account_balances

ADD CONSTRAINT chk_account_balances_current_balance

CHECK (
    current_balance >= 0
);


-- =========================================================
-- LEDGER ENTRIES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE ledger_entries

ADD CONSTRAINT chk_ledger_entries_debit_amount

CHECK (
    debit_amount >= 0
);


ALTER TABLE ledger_entries

ADD CONSTRAINT chk_ledger_entries_credit_amount

CHECK (
    credit_amount >= 0
);


ALTER TABLE ledger_entries

ADD CONSTRAINT chk_ledger_entries_single_side

CHECK (

    (
        debit_amount > 0
        AND credit_amount = 0
    )

    OR

    (
        credit_amount > 0
        AND debit_amount = 0
    )

);


-- =========================================================
-- USER CONSTRAINTS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines user-related integrity constraints used by the
-- authentication and account management subsystems.
--
-- These constraints help protect:
-- - account consistency
-- - authentication integrity
-- - user data validity
-- - operational reliability
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Prevent invalid account states
-- - Enforce database-level validation
-- - Improve authentication reliability
-- - Protect identity-related data
--
-- =========================================================


-- =========================================================
-- USERS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE users

ADD CONSTRAINT chk_users_email

CHECK (
    email LIKE '%@%.%'
);


ALTER TABLE users

ADD CONSTRAINT chk_users_password_hash

CHECK (
    CHAR_LENGTH(password_hash) >= 8
);


ALTER TABLE users

ADD CONSTRAINT chk_users_first_name

CHECK (
    CHAR_LENGTH(first_name) >= 2
);


ALTER TABLE users

ADD CONSTRAINT chk_users_last_name

CHECK (
    CHAR_LENGTH(last_name) >= 2
);


-- =========================================================
-- CLIENTS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE clients

ADD CONSTRAINT chk_clients_email

CHECK (
    email LIKE '%@%.%'
);


ALTER TABLE clients

ADD CONSTRAINT chk_clients_company_name

CHECK (
    CHAR_LENGTH(company_name) >= 2
);


ALTER TABLE clients

ADD CONSTRAINT chk_clients_contact_person_name

CHECK (
    CHAR_LENGTH(contact_person_name) >= 2
);


-- =========================================================
-- ROLES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE roles

ADD CONSTRAINT chk_roles_role_name

CHECK (
    CHAR_LENGTH(role_name) >= 2
);


-- =========================================================
-- PERMISSIONS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE permissions

ADD CONSTRAINT chk_permissions_permission_name

CHECK (
    CHAR_LENGTH(permission_name) >= 3
);



-- =========================================================
-- WORKFLOW INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines advanced indexing strategies for the workflow
-- and project management subsystem.
--
-- These indexes help optimize:
-- - project monitoring
-- - task assignment queries
-- - overdue analysis
-- - reporting workloads
-- - dashboard filtering
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow query optimization
-- - Composite index support
-- - Reporting acceleration
-- - Reduced relational lookup costs
--
-- =========================================================


-- =========================================================
-- PROJECTS INDEXES
-- =========================================================

CREATE INDEX idx_projects_status_due_date

ON projects (
    project_status,
    due_date
);


CREATE INDEX idx_projects_client_status

ON projects (
    client_id,
    project_status
);


CREATE INDEX idx_projects_priority_progress

ON projects (
    priority_level,
    progress_percentage
);


CREATE INDEX idx_projects_reporting

ON projects (
    start_date,
    due_date,
    is_active
);


-- =========================================================
-- TASKS INDEXES
-- =========================================================

CREATE INDEX idx_tasks_assignment_status

ON tasks (
    assigned_user_id,
    task_status_id
);


CREATE INDEX idx_tasks_project_priority

ON tasks (
    project_id,
    priority_id
);


CREATE INDEX idx_tasks_due_date_status

ON tasks (
    due_date,
    task_status_id
);


CREATE INDEX idx_tasks_workload_analysis

ON tasks (
    assigned_user_id,
    progress_percentage,
    due_date
);


CREATE INDEX idx_tasks_billable_reporting

ON tasks (
    is_billable,
    actual_hours
);


-- =========================================================
-- TASK COMMENTS INDEXES
-- =========================================================

CREATE INDEX idx_task_comments_task_created

ON task_comments (
    task_id,
    created_at
);


-- =========================================================
-- CLIENTS INDEXES
-- =========================================================

CREATE INDEX idx_clients_location_analysis

ON clients (
    country,
    city
);


CREATE INDEX idx_clients_activity_tracking

ON clients (
    is_active,
    created_at
);


-- =========================================================
-- FINANCE INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines advanced indexing strategies for the financial
-- subsystem.
--
-- These indexes help optimize:
-- - invoice searches
-- - payment lookups
-- - financial reporting
-- - ledger analysis
-- - balance tracking
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reporting optimization
-- - Composite index support
-- - Financial query acceleration
-- - Reduced full table scans
--
-- =========================================================


-- =========================================================
-- INVOICES INDEXES
-- =========================================================

CREATE INDEX idx_invoices_status_due_date

ON invoices (
    invoice_status,
    due_date
);


CREATE INDEX idx_invoices_client_project

ON invoices (
    client_id,
    project_id
);


CREATE INDEX idx_invoices_payment_tracking

ON invoices (
    is_paid,
    due_date,
    total_amount
);


-- =========================================================
-- PAYMENTS INDEXES
-- =========================================================

CREATE INDEX idx_payments_date_status

ON payments (
    payment_date,
    payment_status
);


CREATE INDEX idx_payments_invoice_date

ON payments (
    invoice_id,
    payment_date
);


CREATE INDEX idx_payments_financial_reporting

ON payments (
    currency_code,
    payment_status,
    payment_date
);


-- =========================================================
-- LEDGER TRANSACTIONS INDEXES
-- =========================================================

CREATE INDEX idx_ledger_transactions_type_status

ON ledger_transactions (
    transaction_type,
    transaction_status
);


CREATE INDEX idx_ledger_transactions_date_reporting

ON ledger_transactions (
    transaction_date,
    currency_code
);


-- =========================================================
-- LEDGER ENTRIES INDEXES
-- =========================================================

CREATE INDEX idx_ledger_entries_account_entry_date

ON ledger_entries (
    account_name,
    entry_date
);


CREATE INDEX idx_ledger_entries_transaction_lookup

ON ledger_entries (
    ledger_transaction_id,
    entry_type
);


-- =========================================================
-- ACCOUNT BALANCES INDEXES
-- =========================================================

CREATE INDEX idx_account_balances_type_status

ON account_balances (
    account_type,
    balance_status
);


CREATE INDEX idx_account_balances_transaction_tracking

ON account_balances (
    last_transaction_at,
    current_balance
);


-- =========================================================
-- AUDIT INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines advanced indexing strategies for audit,
-- activity logging, and system event monitoring.
--
-- These indexes help optimize:
-- - audit searches
-- - activity tracking
-- - event analysis
-- - monitoring dashboards
-- - historical investigations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - High-volume logging optimization
-- - Composite index support
-- - Fast historical lookups
-- - Monitoring acceleration
--
-- =========================================================


-- =========================================================
-- ACTIVITY LOGS INDEXES
-- =========================================================

CREATE INDEX idx_activity_logs_user_timestamp

ON activity_logs (
    user_id,
    activity_timestamp
);


CREATE INDEX idx_activity_logs_entity_tracking

ON activity_logs (
    entity_name,
    entity_id
);


CREATE INDEX idx_activity_logs_type_timestamp

ON activity_logs (
    activity_type,
    activity_timestamp
);


-- =========================================================
-- AUDIT LOGS INDEXES
-- =========================================================

CREATE INDEX idx_audit_logs_entity_operation

ON audit_logs (
    entity_name,
    operation_type
);


CREATE INDEX idx_audit_logs_user_operation

ON audit_logs (
    user_id,
    operation_timestamp
);


CREATE INDEX idx_audit_logs_entity_history

ON audit_logs (
    entity_id,
    operation_timestamp
);


-- =========================================================
-- SYSTEM EVENTS INDEXES
-- =========================================================

CREATE INDEX idx_system_events_severity_status

ON system_events (
    severity_level,
    event_status
);


CREATE INDEX idx_system_events_resolution_tracking

ON system_events (
    is_resolved,
    occurred_at
);


CREATE INDEX idx_system_events_entity_lookup

ON system_events (
    related_entity_name,
    related_entity_id
);


-- =========================================================
-- NOTIFICATIONS INDEXES
-- =========================================================

CREATE INDEX idx_notifications_user_read_status

ON notifications (
    user_id,
    is_read
);


CREATE INDEX idx_notifications_delivery_priority

ON notifications (
    delivery_status,
    priority_level
);


-- =========================================================
-- NOTIFICATION QUEUE INDEXES
-- =========================================================

CREATE INDEX idx_notification_queue_processing

ON notification_queue (
    queue_status,
    is_processed
);


CREATE INDEX idx_notification_queue_retry_tracking

ON notification_queue (
    retry_count,
    max_retry_count
);


CREATE INDEX idx_notification_queue_schedule_processing

ON notification_queue (
    scheduled_at,
    processed_at
);


-- =========================================================
-- VIEW: vw_active_projects
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a centralized reporting view for active
-- projects across the workflow system.
--
-- This view combines:
-- - project information
-- - client information
-- - financial data
-- - task statistics
--
-- The view is designed for:
-- - dashboards
-- - reporting systems
-- - project monitoring
-- - operational analysis
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reporting-oriented structure
-- - Aggregated workflow statistics
-- - Financial visibility
-- - Optimized JOIN operations
--
-- =========================================================

CREATE VIEW vw_active_projects AS

SELECT

    p.project_id,

    p.project_name,

    p.project_code,

    c.company_name AS client_company,

    p.project_status,

    p.priority_level,

    p.start_date,

    p.due_date,

    p.progress_percentage,

    p.estimated_budget,

    p.actual_cost,

    COUNT(t.task_id) AS total_tasks,

    SUM(
        CASE
            WHEN ts.status_name = 'Completed'
            THEN 1
            ELSE 0
        END
    ) AS completed_tasks,

    ROUND(
        (
            SUM(
                CASE
                    WHEN ts.status_name = 'Completed'
                    THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(t.task_id), 0)
        ) * 100,
        2
    ) AS task_completion_rate,

    COUNT(i.invoice_id) AS total_invoices,

    COALESCE(SUM(i.total_amount), 0) AS total_invoice_amount,

    p.created_at

FROM projects p

INNER JOIN clients c
ON p.client_id = c.client_id

LEFT JOIN tasks t
ON p.project_id = t.project_id

LEFT JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

LEFT JOIN invoices i
ON p.project_id = i.project_id

WHERE p.is_active = TRUE
AND p.deleted_at IS NULL

GROUP BY
    p.project_id,
    p.project_name,
    p.project_code,
    c.company_name,
    p.project_status,
    p.priority_level,
    p.start_date,
    p.due_date,
    p.progress_percentage,
    p.estimated_budget,
    p.actual_cost,
    p.created_at;



-- =========================================================
-- VIEW: vw_overdue_tasks
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a reporting view for overdue and incomplete
-- workflow tasks.
--
-- This view is designed to help identify:
-- - delayed operations
-- - overdue assignments
-- - workload bottlenecks
-- - critical workflow issues
--
-- The view combines:
-- - task details
-- - assigned user information
-- - project information
-- - task priority
-- - task status
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow monitoring support
-- - Deadline analysis
-- - Operational reporting optimization
-- - Dashboard compatibility
--
-- =========================================================

CREATE VIEW vw_overdue_tasks AS

SELECT

    t.task_id,

    t.task_title,

    t.task_code,

    p.project_name,

    p.project_code,

    CONCAT(u.first_name, ' ', u.last_name)
    AS assigned_user,

    ts.status_name AS task_status,

    pr.priority_name,

    pr.priority_level,

    t.start_date,

    t.due_date,

    DATEDIFF(CURRENT_DATE, t.due_date)
    AS overdue_days,

    t.progress_percentage,

    t.estimated_hours,

    t.actual_hours,

    t.created_at

FROM tasks t

INNER JOIN projects p
ON t.project_id = p.project_id

INNER JOIN users u
ON t.assigned_user_id = u.user_id

INNER JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

INNER JOIN priorities pr
ON t.priority_id = pr.priority_id

WHERE
    t.due_date < CURRENT_DATE
    AND ts.is_closed_status = FALSE
    AND t.is_active = TRUE
    AND t.deleted_at IS NULL

ORDER BY
    overdue_days DESC,
    pr.priority_level DESC;


-- =========================================================
-- VIEW: vw_financial_summary
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a centralized financial reporting view for
-- invoices, payments, and outstanding balances.
--
-- This view is designed for:
-- - financial dashboards
-- - revenue analysis
-- - payment tracking
-- - invoice monitoring
--
-- The view combines:
-- - invoice information
-- - client information
-- - payment statistics
-- - remaining balances
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial reporting optimization
-- - Aggregated payment calculations
-- - Outstanding balance visibility
-- - Dashboard compatibility
--
-- =========================================================

CREATE VIEW vw_financial_summary AS

SELECT

    i.invoice_id,

    i.invoice_number,

    c.company_name AS client_company,

    p.project_name,

    i.invoice_status,

    i.issue_date,

    i.due_date,

    i.total_amount,

    COALESCE(SUM(pay.payment_amount), 0)
    AS total_paid_amount,

    (
        i.total_amount -
        COALESCE(SUM(pay.payment_amount), 0)
    ) AS remaining_balance,

    COUNT(pay.payment_id)
    AS payment_count,

    CASE
        WHEN (
            i.total_amount -
            COALESCE(SUM(pay.payment_amount), 0)
        ) <= 0
        THEN 'Paid'

        WHEN COALESCE(SUM(pay.payment_amount), 0) > 0
        THEN 'Partially Paid'

        ELSE 'Pending'
    END AS payment_summary_status,

    i.currency_code,

    i.created_at

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

INNER JOIN projects p
ON i.project_id = p.project_id

LEFT JOIN payments pay
ON i.invoice_id = pay.invoice_id

WHERE
    i.is_active = TRUE
    AND i.deleted_at IS NULL

GROUP BY
    i.invoice_id,
    i.invoice_number,
    c.company_name,
    p.project_name,
    i.invoice_status,
    i.issue_date,
    i.due_date,
    i.total_amount,
    i.currency_code,
    i.created_at;



-- =========================================================
-- VIEW: vw_user_workload
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a workload and productivity reporting view
-- for system users.
--
-- This view is designed to analyze:
-- - assigned task volume
-- - completion rates
-- - overdue workloads
-- - estimated vs actual work hours
--
-- The view combines:
-- - user information
-- - task statistics
-- - workload metrics
-- - performance indicators
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workforce analysis support
-- - Reporting optimization
-- - Dashboard compatibility
-- - Aggregated productivity metrics
--
-- =========================================================

CREATE VIEW vw_user_workload AS

SELECT

    u.user_id,

    CONCAT(u.first_name, ' ', u.last_name)
    AS full_name,

    r.role_name,

    COUNT(t.task_id)
    AS total_tasks,

    SUM(
        CASE
            WHEN ts.is_closed_status = TRUE
            THEN 1
            ELSE 0
        END
    ) AS completed_tasks,

    SUM(
        CASE
            WHEN ts.is_closed_status = FALSE
            THEN 1
            ELSE 0
        END
    ) AS active_tasks,

    SUM(
        CASE
            WHEN t.due_date < CURRENT_DATE
            AND ts.is_closed_status = FALSE
            THEN 1
            ELSE 0
        END
    ) AS overdue_tasks,

    ROUND(
        (
            SUM(
                CASE
                    WHEN ts.is_closed_status = TRUE
                    THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(t.task_id), 0)
        ) * 100,
        2
    ) AS completion_rate,

    COALESCE(SUM(t.estimated_hours), 0)
    AS total_estimated_hours,

    COALESCE(SUM(t.actual_hours), 0)
    AS total_actual_hours,

    AVG(t.progress_percentage)
    AS average_progress_percentage,

    u.created_at

FROM users u

INNER JOIN roles r
ON u.role_id = r.role_id

LEFT JOIN tasks t
ON u.user_id = t.assigned_user_id

LEFT JOIN task_statuses ts
ON t.task_status_id = ts.task_status_id

WHERE
    u.is_active = TRUE
    AND u.deleted_at IS NULL

GROUP BY
    u.user_id,
    full_name,
    r.role_name,
    u.created_at;


-- =========================================================
-- VIEW: vw_monthly_revenue
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a monthly financial revenue reporting view
-- based on invoice and payment activity.
--
-- This view is designed for:
-- - financial dashboards
-- - revenue tracking
-- - accounting summaries
-- - monthly business analysis
--
-- The view aggregates:
-- - invoice totals
-- - payment totals
-- - outstanding balances
-- - monthly transaction statistics
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Aggregated financial reporting
-- - Time-based analytics support
-- - Dashboard optimization
-- - Revenue trend analysis
--
-- =========================================================

CREATE VIEW vw_monthly_revenue AS

SELECT

    YEAR(i.issue_date)
    AS revenue_year,

    MONTH(i.issue_date)
    AS revenue_month,

    COUNT(DISTINCT i.invoice_id)
    AS total_invoices,

    COUNT(DISTINCT p.payment_id)
    AS total_payments,

    COALESCE(SUM(i.total_amount), 0)
    AS total_invoice_amount,

    COALESCE(SUM(p.payment_amount), 0)
    AS total_payment_amount,

    (
        COALESCE(SUM(i.total_amount), 0) -
        COALESCE(SUM(p.payment_amount), 0)
    ) AS outstanding_balance,

    AVG(i.total_amount)
    AS average_invoice_amount,

    MAX(i.total_amount)
    AS highest_invoice_amount,

    MIN(i.total_amount)
    AS lowest_invoice_amount

FROM invoices i

LEFT JOIN payments p
ON i.invoice_id = p.invoice_id

WHERE
    i.is_active = TRUE
    AND i.deleted_at IS NULL

GROUP BY
    YEAR(i.issue_date),
    MONTH(i.issue_date)

ORDER BY
    revenue_year DESC,
    revenue_month DESC;



-- =========================================================
-- FUNCTION: fn_calculate_project_cost
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Calculates the estimated operational cost of a project
-- based on task workload and financial data.
--
-- This function helps provide:
-- - project cost analysis
-- - financial reporting
-- - workload cost estimation
-- - dashboard calculations
--
-- CALCULATION SOURCES
-- ---------------------------------------------------------
-- - task actual hours
-- - task estimated hours
-- - invoice totals
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable business calculation
-- - Reporting compatibility
-- - Financial analytics support
-- - Aggregated project insights
--
-- =========================================================

DELIMITER //

CREATE FUNCTION fn_calculate_project_cost (

    p_project_id BIGINT

)

RETURNS DECIMAL(15,2)

DETERMINISTIC

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_total_task_hours DECIMAL(15,2);

    DECLARE v_total_invoice_amount DECIMAL(15,2);

    DECLARE v_total_project_cost DECIMAL(15,2);

    -- =====================================================
    -- CALCULATE TOTAL TASK HOURS
    -- =====================================================

    SELECT
        COALESCE(SUM(actual_hours), 0)

    INTO
        v_total_task_hours

    FROM tasks

    WHERE
        project_id = p_project_id
        AND deleted_at IS NULL;

    -- =====================================================
    -- CALCULATE TOTAL INVOICE AMOUNT
    -- =====================================================

    SELECT
        COALESCE(SUM(total_amount), 0)

    INTO
        v_total_invoice_amount

    FROM invoices

    WHERE
        project_id = p_project_id
        AND deleted_at IS NULL;

    -- =====================================================
    -- BUSINESS COST CALCULATION
    -- -----------------------------------------------------
    -- Example logic:
    -- Each task hour is assumed as 50 currency units.
    -- =====================================================

    SET v_total_project_cost =
        (v_total_task_hours * 50)
        + v_total_invoice_amount;

    -- =====================================================
    -- RETURN RESULT
    -- =====================================================

    RETURN v_total_project_cost;

END //

DELIMITER ;


-- =========================================================
-- FUNCTION: fn_get_user_workload
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Calculates the active workload count for a specific user.
--
-- This function helps provide:
-- - workload analysis
-- - dashboard statistics
-- - productivity metrics
-- - operational reporting
--
-- WORKLOAD RULES
-- ---------------------------------------------------------
-- A task is considered active when:
--
-- - task is not completed
-- - task is not deleted
-- - task remains active
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable workload calculation
-- - Reporting compatibility
-- - Lightweight aggregation logic
-- - Dashboard integration support
--
-- =========================================================

DELIMITER //

CREATE FUNCTION fn_get_user_workload (

    p_user_id BIGINT

)

RETURNS INT

DETERMINISTIC

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_active_task_count INT;

    -- =====================================================
    -- CALCULATE ACTIVE TASK COUNT
    -- =====================================================

    SELECT

        COUNT(t.task_id)

    INTO

        v_active_task_count

    FROM tasks t

    INNER JOIN task_statuses ts
    ON t.task_status_id = ts.task_status_id

    WHERE

        t.assigned_user_id = p_user_id

        AND ts.is_closed_status = FALSE

        AND t.is_active = TRUE

        AND t.deleted_at IS NULL;

    -- =====================================================
    -- RETURN RESULT
    -- =====================================================

    RETURN v_active_task_count;

END //

DELIMITER ;


-- =========================================================
-- FUNCTION: fn_invoice_total
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Calculates the final invoice total amount using:
--
-- - subtotal amount
-- - tax amount
-- - discount amount
--
-- This function helps standardize invoice calculations
-- across the financial subsystem.
--
-- FORMULA
-- ---------------------------------------------------------
-- Final Total =
--
-- subtotal_amount
-- + tax_amount
-- - discount_amount
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable financial calculation
-- - Centralized invoice logic
-- - Reporting compatibility
-- - Financial consistency support
--
-- =========================================================

DELIMITER //

CREATE FUNCTION fn_invoice_total (

    p_subtotal_amount DECIMAL(15,2),

    p_tax_amount DECIMAL(15,2),

    p_discount_amount DECIMAL(15,2)

)

RETURNS DECIMAL(15,2)

DETERMINISTIC

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_final_total DECIMAL(15,2);

    -- =====================================================
    -- CALCULATE FINAL TOTAL
    -- =====================================================

    SET v_final_total =

        (
            p_subtotal_amount
            + p_tax_amount
        )
        - p_discount_amount;

    -- =====================================================
    -- RETURN RESULT
    -- =====================================================

    RETURN v_final_total;

END //

DELIMITER ;


-- =========================================================
-- PROCEDURE: sp_create_project
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates a new project record inside the workflow system.
--
-- This procedure centralizes project creation logic and
-- ensures consistent project initialization.
--
-- The procedure is responsible for:
-- - creating project records
-- - validating basic workflow input
-- - standardizing project creation
-- - reducing duplicated SQL logic
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable business logic
-- - Workflow consistency
-- - Transaction-ready structure
-- - Centralized project creation
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_create_project (

    IN p_client_id BIGINT,

    IN p_project_name VARCHAR(255),

    IN p_project_code VARCHAR(100),

    IN p_project_description TEXT,

    IN p_project_status VARCHAR(100),

    IN p_priority_level VARCHAR(50),

    IN p_start_date DATE,

    IN p_due_date DATE,

    IN p_estimated_budget DECIMAL(15,2),

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_project_name IS NULL
    OR p_project_name = ''
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Project name cannot be empty.';

    END IF;

    -- =====================================================
    -- PROJECT CREATION
    -- =====================================================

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
        created_by

    )

    VALUES (

        p_client_id,
        p_project_name,
        p_project_code,
        p_project_description,
        p_project_status,
        p_priority_level,
        p_start_date,
        p_due_date,
        p_estimated_budget,
        p_created_by

    );

END //

DELIMITER ;



-- =========================================================
-- PROCEDURE: sp_assign_task
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates and assigns a workflow task to a specific user.
--
-- This procedure centralizes task assignment operations
-- and standardizes workflow creation logic.
--
-- The procedure is responsible for:
-- - creating task records
-- - assigning users
-- - initializing workflow states
-- - standardizing task operations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable workflow logic
-- - Assignment consistency
-- - Reporting compatibility
-- - Transaction-ready structure
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_assign_task (

    IN p_project_id BIGINT,

    IN p_assigned_user_id BIGINT,

    IN p_task_status_id BIGINT,

    IN p_priority_id BIGINT,

    IN p_task_title VARCHAR(255),

    IN p_task_description TEXT,

    IN p_task_code VARCHAR(100),

    IN p_start_date DATE,

    IN p_due_date DATE,

    IN p_estimated_hours DECIMAL(10,2),

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_task_title IS NULL
    OR p_task_title = ''
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Task title cannot be empty.';

    END IF;

    -- =====================================================
    -- TASK CREATION
    -- =====================================================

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
        created_by

    )

    VALUES (

        p_project_id,
        p_assigned_user_id,
        p_task_status_id,
        p_priority_id,
        p_task_title,
        p_task_description,
        p_task_code,
        p_start_date,
        p_due_date,
        p_estimated_hours,
        p_created_by

    );

END //

DELIMITER ;



-- =========================================================
-- PROCEDURE: sp_process_payment
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Processes financial payment operations using a
-- transaction-safe workflow.
--
-- This procedure is one of the core financial operations
-- inside the system and is responsible for:
--
-- - creating payment records
-- - generating ledger transactions
-- - creating ledger entries
-- - updating invoice balances
-- - maintaining financial consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Transaction-safe architecture
-- - Rollback protection
-- - Financial consistency
-- - Reusable payment workflow
-- - Accounting-oriented structure
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_process_payment (

    IN p_invoice_id BIGINT,

    IN p_payment_reference VARCHAR(150),

    IN p_payment_method VARCHAR(100),

    IN p_payment_amount DECIMAL(15,2),

    IN p_currency_code VARCHAR(10),

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_invoice_total DECIMAL(15,2);

    DECLARE v_current_paid_amount DECIMAL(15,2);

    DECLARE v_remaining_balance DECIMAL(15,2);

    DECLARE v_ledger_transaction_id BIGINT;

    -- =====================================================
    -- ERROR HANDLER
    -- =====================================================

    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

    END;

    -- =====================================================
    -- START TRANSACTION
    -- =====================================================

    START TRANSACTION;

    -- =====================================================
    -- FETCH INVOICE DATA
    -- =====================================================

    SELECT
        total_amount,
        paid_amount

    INTO
        v_invoice_total,
        v_current_paid_amount

    FROM invoices

    WHERE invoice_id = p_invoice_id

    LIMIT 1;

    -- =====================================================
    -- CALCULATE REMAINING BALANCE
    -- =====================================================

    SET v_remaining_balance =
        v_invoice_total - v_current_paid_amount;

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_payment_amount > v_remaining_balance
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Payment exceeds remaining invoice balance.';

    END IF;

    -- =====================================================
    -- INSERT PAYMENT
    -- =====================================================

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

        p_invoice_id,
        p_payment_reference,
        p_payment_method,
        'Completed',
        p_payment_amount,
        p_currency_code,
        NOW(),
        p_created_by

    );

    -- =====================================================
    -- INSERT LEDGER TRANSACTION
    -- =====================================================

    INSERT INTO ledger_transactions (

        payment_id,
        invoice_id,
        transaction_reference,
        transaction_type,
        transaction_status,
        transaction_date,
        total_amount,
        currency_code,
        created_by

    )

    VALUES (

        LAST_INSERT_ID(),
        p_invoice_id,
        CONCAT('TXN-', UUID()),
        'Payment',
        'Completed',
        NOW(),
        p_payment_amount,
        p_currency_code,
        p_created_by

    );

    -- =====================================================
    -- STORE LEDGER TRANSACTION ID
    -- =====================================================

    SET v_ledger_transaction_id = LAST_INSERT_ID();

    -- =====================================================
    -- INSERT DEBIT ENTRY
    -- =====================================================

    INSERT INTO ledger_entries (

        ledger_transaction_id,
        entry_type,
        account_name,
        debit_amount,
        credit_amount,
        entry_description,
        created_by

    )

    VALUES (

        v_ledger_transaction_id,
        'Debit',
        'Cash Account',
        p_payment_amount,
        0,
        'Cash received from payment.',
        p_created_by

    );

    -- =====================================================
    -- INSERT CREDIT ENTRY
    -- =====================================================

    INSERT INTO ledger_entries (

        ledger_transaction_id,
        entry_type,
        account_name,
        debit_amount,
        credit_amount,
        entry_description,
        created_by

    )

    VALUES (

        v_ledger_transaction_id,
        'Credit',
        'Accounts Receivable',
        0,
        p_payment_amount,
        'Invoice payment processed.',
        p_created_by

    );

    -- =====================================================
    -- UPDATE INVOICE PAID AMOUNT
    -- =====================================================

    UPDATE invoices

    SET
        paid_amount =
            paid_amount + p_payment_amount,

        is_paid =
            CASE
                WHEN (
                    paid_amount + p_payment_amount
                ) >= total_amount
                THEN TRUE
                ELSE FALSE
            END,

        updated_at = NOW()

    WHERE invoice_id = p_invoice_id;

    -- =====================================================
    -- COMMIT TRANSACTION
    -- =====================================================

    COMMIT;

END //

DELIMITER ;


-- =========================================================
-- PROCEDURE: sp_generate_invoice
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Generates a new invoice record for a client project.
--
-- This procedure centralizes invoice creation logic and
-- standardizes financial document generation.
--
-- The procedure is responsible for:
-- - creating invoice records
-- - calculating invoice totals
-- - initializing payment states
-- - ensuring financial consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial workflow standardization
-- - Reusable invoice generation logic
-- - Reporting compatibility
-- - Transaction-ready architecture
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_generate_invoice (

    IN p_client_id BIGINT,

    IN p_project_id BIGINT,

    IN p_invoice_number VARCHAR(100),

    IN p_invoice_status VARCHAR(100),

    IN p_issue_date DATE,

    IN p_due_date DATE,

    IN p_subtotal_amount DECIMAL(15,2),

    IN p_tax_amount DECIMAL(15,2),

    IN p_discount_amount DECIMAL(15,2),

    IN p_currency_code VARCHAR(10),

    IN p_invoice_notes TEXT,

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_total_amount DECIMAL(15,2);

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_subtotal_amount < 0
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Subtotal amount cannot be negative.';

    END IF;

    -- =====================================================
    -- CALCULATE TOTAL AMOUNT
    -- =====================================================

    SET v_total_amount =
        (p_subtotal_amount + p_tax_amount)
        - p_discount_amount;

    -- =====================================================
    -- INSERT INVOICE
    -- =====================================================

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
        invoice_notes,
        created_by

    )

    VALUES (

        p_client_id,
        p_project_id,
        p_invoice_number,
        p_invoice_status,
        p_issue_date,
        p_due_date,
        p_subtotal_amount,
        p_tax_amount,
        p_discount_amount,
        v_total_amount,
        p_currency_code,
        p_invoice_notes,
        p_created_by

    );

END //

DELIMITER ;



-- =========================================================
-- PROCEDURE: sp_close_project
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Closes a project after validating workflow completion
-- and financial conditions.
--
-- This procedure centralizes project closing operations
-- and ensures operational consistency before completion.
--
-- The procedure is responsible for:
-- - validating incomplete tasks
-- - validating unpaid invoices
-- - updating project status
-- - recording completion timestamps
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow integrity protection
-- - Financial consistency validation
-- - Reusable business logic
-- - Transaction-ready structure
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_close_project (

    IN p_project_id BIGINT

)

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_incomplete_task_count INT;

    DECLARE v_unpaid_invoice_count INT;

    -- =====================================================
    -- CHECK INCOMPLETE TASKS
    -- =====================================================

    SELECT COUNT(*)

    INTO v_incomplete_task_count

    FROM tasks t

    INNER JOIN task_statuses ts
    ON t.task_status_id = ts.task_status_id

    WHERE
        t.project_id = p_project_id
        AND ts.is_closed_status = FALSE
        AND t.deleted_at IS NULL;

    -- =====================================================
    -- CHECK UNPAID INVOICES
    -- =====================================================

    SELECT COUNT(*)

    INTO v_unpaid_invoice_count

    FROM invoices

    WHERE
        project_id = p_project_id
        AND is_paid = FALSE
        AND deleted_at IS NULL;

    -- =====================================================
    -- VALIDATE WORKFLOW COMPLETION
    -- =====================================================

    IF v_incomplete_task_count > 0
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Project contains incomplete tasks.';

    END IF;

    -- =====================================================
    -- VALIDATE FINANCIAL COMPLETION
    -- =====================================================

    IF v_unpaid_invoice_count > 0
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Project contains unpaid invoices.';

    END IF;

    -- =====================================================
    -- CLOSE PROJECT
    -- =====================================================

    UPDATE projects

    SET
        project_status = 'Completed',

        completed_at = NOW(),

        updated_at = NOW()

    WHERE
        project_id = p_project_id;

END //

DELIMITER ;



-- =========================================================
-- TRIGGER: trg_payment_completed
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically updates invoice payment information after
-- a successful payment record is inserted.
--
-- This trigger helps maintain:
-- - financial consistency
-- - invoice synchronization
-- - real-time payment tracking
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a payment is created:
--
-- - invoice paid amount is recalculated
-- - invoice payment status is updated
-- - invoice timestamps are synchronized
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Event-driven financial updates
-- - Automated invoice synchronization
-- - Reduced manual update operations
-- - Accounting consistency support
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_payment_completed

AFTER INSERT
ON payments

FOR EACH ROW

BEGIN

    -- =====================================================
    -- UPDATE INVOICE PAYMENT INFORMATION
    -- =====================================================

    UPDATE invoices

    SET

        paid_amount = (

            SELECT
                COALESCE(SUM(payment_amount), 0)

            FROM payments

            WHERE invoice_id = NEW.invoice_id
            AND deleted_at IS NULL

        ),

        is_paid = CASE

            WHEN (

                SELECT
                    COALESCE(SUM(payment_amount), 0)

                FROM payments

                WHERE invoice_id = NEW.invoice_id
                AND deleted_at IS NULL

            ) >= total_amount

            THEN TRUE

            ELSE FALSE

        END,

        updated_at = NOW()

    WHERE invoice_id = NEW.invoice_id;

END //

DELIMITER ;



-- =========================================================
-- TRIGGER: trg_task_activity_log
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically creates activity log records whenever
-- task-related workflow operations occur.
--
-- This trigger improves:
-- - workflow traceability
-- - operational visibility
-- - automated logging
-- - audit support
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a task is created:
--
-- - an activity log entry is generated
-- - task creation events become traceable
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lightweight automation
-- - Event-driven logging
-- - Workflow monitoring support
-- - Centralized operational history
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_task_activity_log

AFTER INSERT
ON tasks

FOR EACH ROW

BEGIN

    -- =====================================================
    -- CREATE ACTIVITY LOG RECORD
    -- =====================================================

    INSERT INTO activity_logs (

        user_id,

        activity_type,

        activity_action,

        entity_name,

        entity_id,

        activity_description,

        activity_timestamp

    )

    VALUES (

        NEW.assigned_user_id,

        'Task',

        'Create',

        'tasks',

        NEW.task_id,

        CONCAT(
            'New task created: ',
            NEW.task_title
        ),

        NOW()

    );

END //

DELIMITER ;



-- =========================================================
-- TRIGGER: trg_update_balance
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically updates account balances whenever new
-- ledger entries are inserted into the accounting system.
--
-- This trigger helps maintain:
-- - real-time balance synchronization
-- - accounting consistency
-- - automated financial calculations
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a ledger entry is created:
--
-- - matching account balance is updated
-- - debit and credit effects are applied
-- - transaction timestamps are synchronized
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial automation support
-- - Real-time accounting updates
-- - Event-driven balance management
-- - Reduced manual reconciliation
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_update_balance

AFTER INSERT
ON ledger_entries

FOR EACH ROW

BEGIN

    -- =====================================================
    -- UPDATE ACCOUNT BALANCE
    -- =====================================================

    UPDATE account_balances

    SET

        current_balance =
            current_balance
            + NEW.debit_amount
            - NEW.credit_amount,

        last_transaction_at = NOW(),

        updated_at = NOW()

    WHERE account_name = NEW.account_name
    AND deleted_at IS NULL;

END //

DELIMITER ;



-- =========================================================
-- TRIGGER: trg_create_notification
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically creates user notifications whenever
-- new tasks are assigned inside the workflow system.
--
-- This trigger improves:
-- - workflow communication
-- - user awareness
-- - task visibility
-- - operational responsiveness
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a task is created:
--
-- - a notification is generated
-- - assigned users receive task alerts
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Event-driven notification system
-- - Automated workflow messaging
-- - Reduced manual communication
-- - Scalable notification architecture
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_create_notification

AFTER INSERT
ON tasks

FOR EACH ROW

BEGIN

    -- =====================================================
    -- CREATE USER NOTIFICATION
    -- =====================================================

    INSERT INTO notifications (

        user_id,

        notification_type,

        notification_title,

        notification_message,

        related_entity_name,

        related_entity_id,

        priority_level,

        delivery_status,

        created_at

    )

    VALUES (

        NEW.assigned_user_id,

        'Task Assignment',

        'New Task Assigned',

        CONCAT(
            'You have been assigned a new task: ',
            NEW.task_title
        ),

        'tasks',

        NEW.task_id,

        'Medium',

        'Pending',

        NOW()

    );

END //

DELIMITER ;