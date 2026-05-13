-- =========================================================
-- FUNCTION: fn_calculate_project_cost
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Calculates the estimated operational cost of a project
-- based on task workload and financial data.
--
-- This function helps provide:
-- - project cost analysis
-- - financial reporting
-- - workload cost estimation
-- - dashboard calculations
--
-- CALCULATION SOURCES
-- ---------------------------------------------------------
-- - task actual hours
-- - task estimated hours
-- - invoice totals
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable business calculation
-- - Reporting compatibility
-- - Financial analytics support
-- - Aggregated project insights
--
-- =========================================================

DELIMITER //

CREATE FUNCTION fn_calculate_project_cost (

    p_project_id BIGINT

)

RETURNS DECIMAL(15,2)

DETERMINISTIC

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_total_task_hours DECIMAL(15,2);

    DECLARE v_total_invoice_amount DECIMAL(15,2);

    DECLARE v_total_project_cost DECIMAL(15,2);

    -- =====================================================
    -- CALCULATE TOTAL TASK HOURS
    -- =====================================================

    SELECT
        COALESCE(SUM(actual_hours), 0)

    INTO
        v_total_task_hours

    FROM tasks

    WHERE
        project_id = p_project_id
        AND deleted_at IS NULL;

    -- =====================================================
    -- CALCULATE TOTAL INVOICE AMOUNT
    -- =====================================================

    SELECT
        COALESCE(SUM(total_amount), 0)

    INTO
        v_total_invoice_amount

    FROM invoices

    WHERE
        project_id = p_project_id
        AND deleted_at IS NULL;

    -- =====================================================
    -- BUSINESS COST CALCULATION
    -- -----------------------------------------------------
    -- Example logic:
    -- Each task hour is assumed as 50 currency units.
    -- =====================================================

    SET v_total_project_cost =
        (v_total_task_hours * 50)
        + v_total_invoice_amount;

    -- =====================================================
    -- RETURN RESULT
    -- =====================================================

    RETURN v_total_project_cost;

END //

DELIMITER ;