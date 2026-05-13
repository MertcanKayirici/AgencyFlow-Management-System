-- =========================================================
-- TABLE: notification_queue
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores queued notification delivery records used for
-- asynchronous notification processing.
--
-- This table acts as a lightweight queue layer for:
-- - email notifications
-- - push notifications
-- - in-app alerts
-- - background delivery jobs
--
-- Queue-based processing improves:
-- - scalability
-- - delivery reliability
-- - asynchronous workflow support
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Queue-oriented architecture
-- - Retry support
-- - Delivery tracking
-- - Failure monitoring
-- - Scalable processing compatibility
--
-- =========================================================

CREATE TABLE notification_queue (

    queue_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    notification_id BIGINT NOT NULL,

    queue_status VARCHAR(100) NOT NULL,

    delivery_channel VARCHAR(100) NOT NULL,

    retry_count INT NOT NULL DEFAULT 0,

    max_retry_count INT NOT NULL DEFAULT 3,

    scheduled_at TIMESTAMP NULL DEFAULT NULL,

    processed_at TIMESTAMP NULL DEFAULT NULL,

    failed_at TIMESTAMP NULL DEFAULT NULL,

    failure_reason TEXT,

    processor_identifier VARCHAR(255),

    is_processed BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_notification_queue_notification
    FOREIGN KEY (notification_id)
    REFERENCES notifications(notification_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_notification_queue_notification_id
ON notification_queue(notification_id);

CREATE INDEX idx_notification_queue_queue_status
ON notification_queue(queue_status);

CREATE INDEX idx_notification_queue_delivery_channel
ON notification_queue(delivery_channel);

CREATE INDEX idx_notification_queue_is_processed
ON notification_queue(is_processed);

CREATE INDEX idx_notification_queue_scheduled_at
ON notification_queue(scheduled_at);

CREATE INDEX idx_notification_queue_created_at
ON notification_queue(created_at);