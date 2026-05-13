-- =========================================================
-- MIGRATION: V6__soft_delete_support
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Adds soft delete support across major AgencyFlow
-- database entities.
--
-- This migration improves:
-- - data recovery capability
-- - audit traceability
-- - safe deletion workflows
-- - historical data preservation
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - workflow entities
-- - financial entities
-- - audit entities
-- - notification entities
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Non-destructive delete strategy
-- - Enterprise data retention support
-- - Safer operational workflows
-- - Audit compatibility
--
-- =========================================================


-- =========================================================
-- USERS
-- =========================================================

ALTER TABLE users

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- CLIENTS
-- =========================================================

ALTER TABLE clients

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- PROJECTS
-- =========================================================

ALTER TABLE projects

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- TASKS
-- =========================================================

ALTER TABLE tasks

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- TASK COMMENTS
-- =========================================================

ALTER TABLE task_comments

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- INVOICES
-- =========================================================

ALTER TABLE invoices

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- PAYMENTS
-- =========================================================

ALTER TABLE payments

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- LEDGER TRANSACTIONS
-- =========================================================

ALTER TABLE ledger_transactions

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- LEDGER ENTRIES
-- =========================================================

ALTER TABLE ledger_entries

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- ACCOUNT BALANCES
-- =========================================================

ALTER TABLE account_balances

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- ACTIVITY LOGS
-- =========================================================

ALTER TABLE activity_logs

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- AUDIT LOGS
-- =========================================================

ALTER TABLE audit_logs

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- SYSTEM EVENTS
-- =========================================================

ALTER TABLE system_events

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- NOTIFICATIONS
-- =========================================================

ALTER TABLE notifications

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- NOTIFICATION QUEUE
-- =========================================================

ALTER TABLE notification_queue

ADD COLUMN deleted_at DATETIME NULL;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Soft delete support successfully installed.
--
-- =========================================================