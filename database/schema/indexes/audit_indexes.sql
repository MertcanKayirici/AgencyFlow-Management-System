-- =========================================================
-- AUDIT INDEXES
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines advanced indexing strategies for audit,
-- activity logging, and system event monitoring.
--
-- These indexes help optimize:
-- - audit searches
-- - activity tracking
-- - event analysis
-- - monitoring dashboards
-- - historical investigations
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - High-volume logging optimization
-- - Composite index support
-- - Fast historical lookups
-- - Monitoring acceleration
--
-- =========================================================


-- =========================================================
-- ACTIVITY LOGS INDEXES
-- =========================================================

CREATE INDEX idx_activity_logs_user_timestamp

ON activity_logs (
    user_id,
    activity_timestamp
);


CREATE INDEX idx_activity_logs_entity_tracking

ON activity_logs (
    entity_name,
    entity_id
);


CREATE INDEX idx_activity_logs_type_timestamp

ON activity_logs (
    activity_type,
    activity_timestamp
);


-- =========================================================
-- AUDIT LOGS INDEXES
-- =========================================================

CREATE INDEX idx_audit_logs_entity_operation

ON audit_logs (
    entity_name,
    operation_type
);


CREATE INDEX idx_audit_logs_user_operation

ON audit_logs (
    user_id,
    operation_timestamp
);


CREATE INDEX idx_audit_logs_entity_history

ON audit_logs (
    entity_id,
    operation_timestamp
);


-- =========================================================
-- SYSTEM EVENTS INDEXES
-- =========================================================

CREATE INDEX idx_system_events_severity_status

ON system_events (
    severity_level,
    event_status
);


CREATE INDEX idx_system_events_resolution_tracking

ON system_events (
    is_resolved,
    occurred_at
);


CREATE INDEX idx_system_events_entity_lookup

ON system_events (
    related_entity_name,
    related_entity_id
);


-- =========================================================
-- NOTIFICATIONS INDEXES
-- =========================================================

CREATE INDEX idx_notifications_user_read_status

ON notifications (
    user_id,
    is_read
);


CREATE INDEX idx_notifications_delivery_priority

ON notifications (
    delivery_status,
    priority_level
);


-- =========================================================
-- NOTIFICATION QUEUE INDEXES
-- =========================================================

CREATE INDEX idx_notification_queue_processing

ON notification_queue (
    queue_status,
    is_processed
);


CREATE INDEX idx_notification_queue_retry_tracking

ON notification_queue (
    retry_count,
    max_retry_count
);


CREATE INDEX idx_notification_queue_schedule_processing

ON notification_queue (
    scheduled_at,
    processed_at
);