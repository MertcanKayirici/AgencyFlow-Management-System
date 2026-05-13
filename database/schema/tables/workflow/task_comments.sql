-- =========================================================
-- TABLE: task_comments
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Stores task-related comments and discussion records.
--
-- This table enables communication and collaboration
-- between users inside the workflow system.
--
-- Comments may include:
-- - progress updates
-- - technical notes
-- - status explanations
-- - operational discussions
--
-- Each comment belongs to:
-- - a task
-- - a user
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Collaboration support
-- - Audit-friendly communication history
-- - User-task relationship tracking
-- - Soft delete compatibility
--
-- =========================================================

CREATE TABLE task_comments (

    comment_id BIGINT PRIMARY KEY AUTO_INCREMENT,

    task_id BIGINT NOT NULL,

    user_id BIGINT NOT NULL,

    comment_content TEXT NOT NULL,

    is_edited BOOLEAN NOT NULL DEFAULT FALSE,

    edited_at TIMESTAMP NULL DEFAULT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NULL DEFAULT NULL
    ON UPDATE CURRENT_TIMESTAMP,

    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_task_comments_task
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id),

    CONSTRAINT fk_task_comments_user
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)

);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_task_comments_task_id
ON task_comments(task_id);

CREATE INDEX idx_task_comments_user_id
ON task_comments(user_id);

CREATE INDEX idx_task_comments_created_at
ON task_comments(created_at);

CREATE INDEX idx_task_comments_is_active
ON task_comments(is_active);