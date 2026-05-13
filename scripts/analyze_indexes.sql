-- =========================================================
-- SCRIPT: ANALYZE INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Analyzes index usage and optimization opportunities
-- across the AgencyFlow database system.
--
-- This script helps identify:
-- - index utilization
-- - inefficient queries
-- - full table scans
-- - missing optimization opportunities
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Performance optimization support
-- - Query analysis assistance
-- - Scalability monitoring
-- - Database tuning workflow
--
-- =========================================================


-- =========================================================
-- SHOW INDEXES: PROJECTS
-- =========================================================

SHOW INDEXES

FROM projects;


-- =========================================================
-- SHOW INDEXES: TASKS
-- =========================================================

SHOW INDEXES

FROM tasks;


-- =========================================================
-- SHOW INDEXES: INVOICES
-- =========================================================

SHOW INDEXES

FROM invoices;


-- =========================================================
-- SHOW INDEXES: PAYMENTS
-- =========================================================

SHOW INDEXES

FROM payments;


-- =========================================================
-- SHOW INDEXES: ACTIVITY LOGS
-- =========================================================

SHOW INDEXES

FROM activity_logs;


-- =========================================================
-- INDEX CARDINALITY ANALYSIS
-- =========================================================

SELECT

    table_name,

    index_name,

    cardinality

FROM information_schema.statistics

WHERE table_schema = 'agencyflow_db'

ORDER BY
    table_name,
    index_name;


-- =========================================================
-- POTENTIAL FULL TABLE SCAN CHECK
-- =========================================================

EXPLAIN

SELECT *

FROM tasks

WHERE progress_percentage > 50;


-- =========================================================
-- SCRIPT COMPLETED
-- =========================================================
--
-- Suggested analysis:
--
-- - Review cardinality values
-- - Detect redundant indexes
-- - Identify missing indexes
-- - Monitor full table scan behavior
--
-- =========================================================