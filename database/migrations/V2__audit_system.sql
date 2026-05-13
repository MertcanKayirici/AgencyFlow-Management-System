-- =========================================================
-- MIGRATION: V2__audit_system
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates the audit and activity tracking subsystem for
-- the AgencyFlow Management System.
--
-- This migration initializes:
-- - activity logging
-- - audit tracking
-- - system event monitoring
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - activity logs
-- - audit logs
-- - system events
-- - audit indexes
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Centralized activity monitoring
-- - Enterprise audit architecture
-- - Historical event tracking
-- - Security and accountability support
--
-- =========================================================


-- =========================================================
-- AUDIT TABLES
-- =========================================================

SOURCE ../schema/tables/audit/activity_logs.sql;

SOURCE ../schema/tables/audit/audit_logs.sql;

SOURCE ../schema/tables/audit/system_events.sql;


-- =========================================================
-- AUDIT INDEXES
-- =========================================================

SOURCE ../schema/indexes/audit_indexes.sql;


-- =========================================================
-- AUDIT SUPPORT TRIGGERS
-- =========================================================

SOURCE ../schema/triggers/trg_task_activity_log.sql;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Audit subsystem successfully installed.
--
-- =========================================================