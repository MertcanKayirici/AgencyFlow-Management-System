-- =========================================================
-- MIGRATION: V1__initial_schema
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates the initial core database schema for the
-- AgencyFlow Management System.
--
-- This migration initializes:
-- - authentication subsystem
-- - workflow subsystem
-- - core relational architecture
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - roles
-- - permissions
-- - users
-- - clients
-- - projects
-- - task statuses
-- - priorities
-- - tasks
-- - task comments
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Modular schema initialization
-- - Relational integrity support
-- - Enterprise-ready structure
-- - Migration-first architecture
--
-- =========================================================


-- =========================================================
-- AUTH MODULE
-- =========================================================

SOURCE ../schema/tables/auth/roles.sql;

SOURCE ../schema/tables/auth/permissions.sql;

SOURCE ../schema/tables/auth/users.sql;


-- =========================================================
-- WORKFLOW MODULE
-- =========================================================

SOURCE ../schema/tables/workflow/clients.sql;

SOURCE ../schema/tables/workflow/projects.sql;

SOURCE ../schema/tables/workflow/task_statuses.sql;

SOURCE ../schema/tables/workflow/priorities.sql;

SOURCE ../schema/tables/workflow/tasks.sql;

SOURCE ../schema/tables/workflow/task_comments.sql;


-- =========================================================
-- WORKFLOW CONSTRAINTS
-- =========================================================

SOURCE ../schema/constraints/workflow_constraints.sql;

SOURCE ../schema/constraints/user_constraints.sql;


-- =========================================================
-- WORKFLOW INDEXES
-- =========================================================

SOURCE ../schema/indexes/workflow_indexes.sql;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Initial schema successfully installed.
--
-- =========================================================