-- =========================================================
-- TABLE: audit_logs
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores detailed audit records for sensitive and critical
-- system operations.
--
-- Unlike activity logs, audit logs focus on:
-- - security-sensitive changes
-- - data modification tracking
-- - before/after value monitoring
-- - compliance-oriented history
--
-- This table improves:
-- - traceability
-- - accountability
-- - debugging
-- - security analysis
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Immutable-style logging strategy
-- - Historical change tracking
-- - Security-focused structure
-- - Long-term audit support
--
-- =========================================================

CREATE TABLE audit_logs (

    audit_log_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    user_id BIGINT,

    entity_name VARCHAR(150) NOT NULL,

    entity_id BIGINT NOT NULL,

    operation_type VARCHAR(100) NOT NULL,

    old_values JSON,

    new_values JSON,

    change_summary TEXT,

    ip_address VARCHAR(100),

    user_agent TEXT,

    operation_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_logs_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_audit_logs_user_id
ON audit_logs(user_id);

CREATE INDEX idx_audit_logs_entity_name
ON audit_logs(entity_name);

CREATE INDEX idx_audit_logs_entity_id
ON audit_logs(entity_id);

CREATE INDEX idx_audit_logs_operation_type
ON audit_logs(operation_type);

CREATE INDEX idx_audit_logs_operation_timestamp
ON audit_logs(operation_timestamp);