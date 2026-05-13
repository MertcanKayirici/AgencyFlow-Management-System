-- =========================================================
-- PROCEDURE: sp_close_project
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Closes a project after validating workflow completion
-- and financial conditions.
--
-- This procedure centralizes project closing operations
-- and ensures operational consistency before completion.
--
-- The procedure is responsible for:
-- - validating incomplete tasks
-- - validating unpaid invoices
-- - updating project status
-- - recording completion timestamps
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Workflow integrity protection
-- - Financial consistency validation
-- - Reusable business logic
-- - Transaction-ready structure
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_close_project (

    IN p_project_id BIGINT

)

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_incomplete_task_count INT;

    DECLARE v_unpaid_invoice_count INT;

    -- =====================================================
    -- CHECK INCOMPLETE TASKS
    -- =====================================================

    SELECT COUNT(*)

    INTO v_incomplete_task_count

    FROM tasks t

    INNER JOIN task_statuses ts
    ON t.task_status_id = ts.task_status_id

    WHERE
        t.project_id = p_project_id
        AND ts.is_closed_status = FALSE
        AND t.deleted_at IS NULL;

    -- =====================================================
    -- CHECK UNPAID INVOICES
    -- =====================================================

    SELECT COUNT(*)

    INTO v_unpaid_invoice_count

    FROM invoices

    WHERE
        project_id = p_project_id
        AND is_paid = FALSE
        AND deleted_at IS NULL;

    -- =====================================================
    -- VALIDATE WORKFLOW COMPLETION
    -- =====================================================

    IF v_incomplete_task_count > 0
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Project contains incomplete tasks.';

    END IF;

    -- =====================================================
    -- VALIDATE FINANCIAL COMPLETION
    -- =====================================================

    IF v_unpaid_invoice_count > 0
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Project contains unpaid invoices.';

    END IF;

    -- =====================================================
    -- CLOSE PROJECT
    -- =====================================================

    UPDATE projects

    SET
        project_status = 'Completed',

        completed_at = NOW(),

        updated_at = NOW()

    WHERE
        project_id = p_project_id;

END //

DELIMITER ;