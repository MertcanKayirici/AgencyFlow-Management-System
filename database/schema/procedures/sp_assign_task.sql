-- =========================================================
-- PROCEDURE: sp_assign_task
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates and assigns a workflow task to a specific user.
--
-- This procedure centralizes task assignment operations
-- and standardizes workflow creation logic.
--
-- The procedure is responsible for:
-- - creating task records
-- - assigning users
-- - initializing workflow states
-- - standardizing task operations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable workflow logic
-- - Assignment consistency
-- - Reporting compatibility
-- - Transaction-ready structure
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_assign_task (

    IN p_project_id BIGINT,

    IN p_assigned_user_id BIGINT,

    IN p_task_status_id BIGINT,

    IN p_priority_id BIGINT,

    IN p_task_title VARCHAR(255),

    IN p_task_description TEXT,

    IN p_task_code VARCHAR(100),

    IN p_start_date DATE,

    IN p_due_date DATE,

    IN p_estimated_hours DECIMAL(10,2),

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_task_title IS NULL
    OR p_task_title = ''
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Task title cannot be empty.';

    END IF;

    -- =====================================================
    -- TASK CREATION
    -- =====================================================

    INSERT INTO tasks (

        project_id,
        assigned_user_id,
        task_status_id,
        priority_id,
        task_title,
        task_description,
        task_code,
        start_date,
        due_date,
        estimated_hours,
        created_by

    )

    VALUES (

        p_project_id,
        p_assigned_user_id,
        p_task_status_id,
        p_priority_id,
        p_task_title,
        p_task_description,
        p_task_code,
        p_start_date,
        p_due_date,
        p_estimated_hours,
        p_created_by

    );

END //

DELIMITER ;