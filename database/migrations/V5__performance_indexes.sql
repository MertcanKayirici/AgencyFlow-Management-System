-- =========================================================
-- MIGRATION: V5__performance_indexes
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates advanced indexing strategies for workflow,
-- financial, and audit subsystems.
--
-- This migration improves:
-- - query performance
-- - reporting speed
-- - aggregation efficiency
-- - scalability readiness
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - workflow indexes
-- - financial indexes
-- - audit indexes
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Composite index support
-- - Reduced full table scans
-- - Reporting optimization
-- - Enterprise performance tuning
--
-- =========================================================


-- =========================================================
-- WORKFLOW PERFORMANCE INDEXES
-- =========================================================

SOURCE ../schema/indexes/workflow_indexes.sql;


-- =========================================================
-- FINANCIAL PERFORMANCE INDEXES
-- =========================================================

SOURCE ../schema/indexes/finance_indexes.sql;


-- =========================================================
-- AUDIT PERFORMANCE INDEXES
-- =========================================================

SOURCE ../schema/indexes/audit_indexes.sql;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Performance indexes successfully installed.
--
-- =========================================================