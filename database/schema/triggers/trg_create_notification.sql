-- =========================================================
-- TRIGGER: trg_create_notification
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically creates user notifications whenever
-- new tasks are assigned inside the workflow system.
--
-- This trigger improves:
-- - workflow communication
-- - user awareness
-- - task visibility
-- - operational responsiveness
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a task is created:
--
-- - a notification is generated
-- - assigned users receive task alerts
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Event-driven notification system
-- - Automated workflow messaging
-- - Reduced manual communication
-- - Scalable notification architecture
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_create_notification

AFTER INSERT
ON tasks

FOR EACH ROW

BEGIN

    -- =====================================================
    -- CREATE USER NOTIFICATION
    -- =====================================================

    INSERT INTO notifications (

        user_id,

        notification_type,

        notification_title,

        notification_message,

        related_entity_name,

        related_entity_id,

        priority_level,

        delivery_status,

        created_at

    )

    VALUES (

        NEW.assigned_user_id,

        'Task Assignment',

        'New Task Assigned',

        CONCAT(
            'You have been assigned a new task: ',
            NEW.task_title
        ),

        'tasks',

        NEW.task_id,

        'Medium',

        'Pending',

        NOW()

    );

END //

DELIMITER ;