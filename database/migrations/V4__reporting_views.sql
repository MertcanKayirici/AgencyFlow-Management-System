-- =========================================================
-- MIGRATION: V4__reporting_views
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates reporting and analytics views for the
-- AgencyFlow Management System.
--
-- This migration initializes:
-- - workflow reporting views
-- - financial reporting views
-- - workload analytics
-- - dashboard-ready queries
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - active projects reporting
-- - overdue task reporting
-- - financial summaries
-- - workload analytics
-- - revenue reporting
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reporting optimization
-- - Dashboard compatibility
-- - Centralized analytical queries
-- - Readability and maintainability
--
-- =========================================================


-- =========================================================
-- WORKFLOW REPORTING VIEWS
-- =========================================================

SOURCE ../schema/views/vw_active_projects.sql;

SOURCE ../schema/views/vw_overdue_tasks.sql;

SOURCE ../schema/views/vw_user_workload.sql;


-- =========================================================
-- FINANCIAL REPORTING VIEWS
-- =========================================================

SOURCE ../schema/views/vw_financial_summary.sql;

SOURCE ../schema/views/vw_monthly_revenue.sql;


-- =========================================================
-- REPORTING FUNCTIONS
-- =========================================================

SOURCE ../schema/functions/fn_get_user_workload.sql;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Reporting and analytics views successfully installed.
--
-- =========================================================