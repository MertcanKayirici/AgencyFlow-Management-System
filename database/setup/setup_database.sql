-- =========================================================
-- AGENCYFLOW MANAGEMENT SYSTEM
-- FULL DATABASE SETUP
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- This script initializes the entire AgencyFlow database
-- architecture from scratch.
--
-- The setup process includes:
-- - database creation
-- - table creation
-- - views
-- - procedures
-- - functions
-- - triggers
-- - constraints
-- - indexes
-- - seed data
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Modular database architecture
-- - Centralized installation workflow
-- - Enterprise-style setup structure
-- - Development-friendly initialization
--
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
-- AUTH TABLES
-- =========================================================

SOURCE ../schema/tables/auth/roles.sql;

SOURCE ../schema/tables/auth/permissions.sql;

SOURCE ../schema/tables/auth/users.sql;


-- =========================================================
-- WORKFLOW TABLES
-- =========================================================

SOURCE ../schema/tables/workflow/clients.sql;

SOURCE ../schema/tables/workflow/projects.sql;

SOURCE ../schema/tables/workflow/task_statuses.sql;

SOURCE ../schema/tables/workflow/priorities.sql;

SOURCE ../schema/tables/workflow/tasks.sql;

SOURCE ../schema/tables/workflow/task_comments.sql;


-- =========================================================
-- FINANCE TABLES
-- =========================================================

SOURCE ../schema/tables/finance/invoices.sql;

SOURCE ../schema/tables/finance/payments.sql;

SOURCE ../schema/tables/finance/ledger_transactions.sql;

SOURCE ../schema/tables/finance/ledger_entries.sql;

SOURCE ../schema/tables/finance/account_balances.sql;


-- =========================================================
-- AUDIT TABLES
-- =========================================================

SOURCE ../schema/tables/audit/activity_logs.sql;

SOURCE ../schema/tables/audit/audit_logs.sql;

SOURCE ../schema/tables/audit/system_events.sql;


-- =========================================================
-- NOTIFICATION TABLES
-- =========================================================

SOURCE ../schema/tables/notifications/notifications.sql;

SOURCE ../schema/tables/notifications/notification_queue.sql;


-- =========================================================
-- VIEWS
-- =========================================================

SOURCE ../schema/views/vw_active_projects.sql;

SOURCE ../schema/views/vw_overdue_tasks.sql;

SOURCE ../schema/views/vw_financial_summary.sql;

SOURCE ../schema/views/vw_user_workload.sql;

SOURCE ../schema/views/vw_monthly_revenue.sql;


-- =========================================================
-- PROCEDURES
-- =========================================================

SOURCE ../schema/procedures/sp_create_project.sql;

SOURCE ../schema/procedures/sp_assign_task.sql;

SOURCE ../schema/procedures/sp_process_payment.sql;

SOURCE ../schema/procedures/sp_generate_invoice.sql;

SOURCE ../schema/procedures/sp_close_project.sql;


-- =========================================================
-- FUNCTIONS
-- =========================================================

SOURCE ../schema/functions/fn_calculate_project_cost.sql;

SOURCE ../schema/functions/fn_get_user_workload.sql;

SOURCE ../schema/functions/fn_invoice_total.sql;


-- =========================================================
-- TRIGGERS
-- =========================================================

SOURCE ../schema/triggers/trg_payment_completed.sql;

SOURCE ../schema/triggers/trg_task_activity_log.sql;

SOURCE ../schema/triggers/trg_update_balance.sql;

SOURCE ../schema/triggers/trg_create_notification.sql;


-- =========================================================
-- CONSTRAINTS
-- =========================================================

SOURCE ../schema/constraints/finance_constraints.sql;

SOURCE ../schema/constraints/workflow_constraints.sql;

SOURCE ../schema/constraints/user_constraints.sql;


-- =========================================================
-- INDEXES
-- =========================================================

SOURCE ../schema/indexes/finance_indexes.sql;

SOURCE ../schema/indexes/workflow_indexes.sql;

SOURCE ../schema/indexes/audit_indexes.sql;


-- =========================================================
-- SEEDS
-- =========================================================

SOURCE ../seeds/seed_basic.sql;


-- =========================================================
-- FINALIZATION
-- =========================================================

SET FOREIGN_KEY_CHECKS = 1;


-- =========================================================
-- SETUP COMPLETED
-- =========================================================
--
-- AgencyFlow database installation completed successfully.
--
-- =========================================================