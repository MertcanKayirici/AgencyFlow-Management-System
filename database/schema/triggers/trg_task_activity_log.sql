-- =========================================================
-- TRIGGER: trg_task_activity_log
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically creates activity log records whenever
-- task-related workflow operations occur.
--
-- This trigger improves:
-- - workflow traceability
-- - operational visibility
-- - automated logging
-- - audit support
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a task is created:
--
-- - an activity log entry is generated
-- - task creation events become traceable
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Lightweight automation
-- - Event-driven logging
-- - Workflow monitoring support
-- - Centralized operational history
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_task_activity_log

AFTER INSERT
ON tasks

FOR EACH ROW

BEGIN

    -- =====================================================
    -- CREATE ACTIVITY LOG RECORD
    -- =====================================================

    INSERT INTO activity_logs (

        user_id,

        activity_type,

        activity_action,

        entity_name,

        entity_id,

        activity_description,

        activity_timestamp

    )

    VALUES (

        NEW.assigned_user_id,

        'Task',

        'Create',

        'tasks',

        NEW.task_id,

        CONCAT(
            'New task created: ',
            NEW.task_title
        ),

        NOW()

    );

END //

DELIMITER ;