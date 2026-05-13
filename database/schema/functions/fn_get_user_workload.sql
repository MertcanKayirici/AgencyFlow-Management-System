-- =========================================================
-- FUNCTION: fn_get_user_workload
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Calculates the active workload count for a specific user.
--
-- This function helps provide:
-- - workload analysis
-- - dashboard statistics
-- - productivity metrics
-- - operational reporting
--
-- WORKLOAD RULES
-- ---------------------------------------------------------
-- A task is considered active when:
--
-- - task is not completed
-- - task is not deleted
-- - task remains active
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable workload calculation
-- - Reporting compatibility
-- - Lightweight aggregation logic
-- - Dashboard integration support
--
-- =========================================================

DELIMITER //

CREATE FUNCTION fn_get_user_workload (

    p_user_id BIGINT

)

RETURNS INT

DETERMINISTIC

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_active_task_count INT;

    -- =====================================================
    -- CALCULATE ACTIVE TASK COUNT
    -- =====================================================

    SELECT

        COUNT(t.task_id)

    INTO

        v_active_task_count

    FROM tasks t

    INNER JOIN task_statuses ts
    ON t.task_status_id = ts.task_status_id

    WHERE

        t.assigned_user_id = p_user_id

        AND ts.is_closed_status = FALSE

        AND t.is_active = TRUE

        AND t.deleted_at IS NULL;

    -- =====================================================
    -- RETURN RESULT
    -- =====================================================

    RETURN v_active_task_count;

END //

DELIMITER ;