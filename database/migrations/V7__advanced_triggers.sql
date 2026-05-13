-- =========================================================
-- MIGRATION: V7__advanced_triggers
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates advanced trigger-based automation workflows
-- inside the AgencyFlow database architecture.
--
-- This migration initializes:
-- - financial automation
-- - activity tracking automation
-- - balance synchronization
-- - notification automation
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - payment triggers
-- - activity log triggers
-- - balance update triggers
-- - notification triggers
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Event-driven database behavior
-- - Automated workflow support
-- - Financial consistency protection
-- - Centralized automation architecture
--
-- =========================================================


-- =========================================================
-- PAYMENT AUTOMATION TRIGGERS
-- =========================================================

SOURCE ../schema/triggers/trg_payment_completed.sql;

SOURCE ../schema/triggers/trg_update_balance.sql;


-- =========================================================
-- WORKFLOW ACTIVITY TRIGGERS
-- =========================================================

SOURCE ../schema/triggers/trg_task_activity_log.sql;


-- =========================================================
-- NOTIFICATION AUTOMATION TRIGGERS
-- =========================================================

SOURCE ../schema/triggers/trg_create_notification.sql;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Advanced triggers successfully installed.
--
-- =========================================================