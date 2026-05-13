-- =========================================================
-- AGENCYFLOW MANAGEMENT SYSTEM
-- DATABASE RESET SCRIPT
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Resets the AgencyFlow database environment by removing
-- all database objects and rebuilding the system from
-- the centralized setup script.
--
-- This script is intended for:
-- - development resets
-- - local environment cleanup
-- - integration testing
-- - repeatable setup workflows
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Safe development reset workflow
-- - Centralized rebuild strategy
-- - Consistent environment recreation
--
-- =========================================================


-- =========================================================
-- DISABLE FOREIGN KEY CHECKS
-- =========================================================

SET FOREIGN_KEY_CHECKS = 0;


-- =========================================================
-- DROP DATABASE
-- =========================================================

DROP DATABASE IF EXISTS agencyflow_db;


-- =========================================================
-- ENABLE FOREIGN KEY CHECKS
-- =========================================================

SET FOREIGN_KEY_CHECKS = 1;


-- =========================================================
-- REBUILD DATABASE
-- =========================================================

SOURCE setup_database.sql;


-- =========================================================
-- RESET COMPLETED
-- =========================================================
--
-- AgencyFlow database reset completed successfully.
--
-- =========================================================