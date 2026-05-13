-- =========================================================
-- AGENCYFLOW MANAGEMENT SYSTEM
-- DATABASE TEARDOWN SCRIPT
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Completely removes the AgencyFlow database environment.
--
-- This script is intended for:
-- - environment cleanup
-- - CI/CD teardown operations
-- - development environment resets
-- - automated testing cleanup
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Safe database removal
-- - Minimal teardown workflow
-- - Automation-friendly structure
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
-- TEARDOWN COMPLETED
-- =========================================================
--
-- AgencyFlow database environment removed successfully.
--
-- =========================================================