-- =========================================================
-- MIGRATION: V3__financial_module
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates the financial and accounting subsystem for the
-- AgencyFlow Management System.
--
-- This migration initializes:
-- - invoicing
-- - payment processing
-- - ledger accounting
-- - balance management
--
-- MODULES INCLUDED
-- ---------------------------------------------------------
-- - invoices
-- - payments
-- - ledger transactions
-- - ledger entries
-- - account balances
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial consistency support
-- - Accounting-ready architecture
-- - Transaction safety
-- - Enterprise financial structure
--
-- =========================================================


-- =========================================================
-- FINANCIAL TABLES
-- =========================================================

SOURCE ../schema/tables/finance/invoices.sql;

SOURCE ../schema/tables/finance/payments.sql;

SOURCE ../schema/tables/finance/ledger_transactions.sql;

SOURCE ../schema/tables/finance/ledger_entries.sql;

SOURCE ../schema/tables/finance/account_balances.sql;


-- =========================================================
-- FINANCIAL CONSTRAINTS
-- =========================================================

SOURCE ../schema/constraints/finance_constraints.sql;


-- =========================================================
-- FINANCIAL INDEXES
-- =========================================================

SOURCE ../schema/indexes/finance_indexes.sql;


-- =========================================================
-- FINANCIAL FUNCTIONS
-- =========================================================

SOURCE ../schema/functions/fn_invoice_total.sql;

SOURCE ../schema/functions/fn_calculate_project_cost.sql;


-- =========================================================
-- FINANCIAL PROCEDURES
-- =========================================================

SOURCE ../schema/procedures/sp_process_payment.sql;

SOURCE ../schema/procedures/sp_generate_invoice.sql;


-- =========================================================
-- MIGRATION COMPLETED
-- =========================================================
--
-- Financial subsystem successfully installed.
--
-- =========================================================