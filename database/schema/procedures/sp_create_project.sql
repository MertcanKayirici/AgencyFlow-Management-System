-- =========================================================
-- PROCEDURE: sp_create_project
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Creates a new project record inside the workflow system.
--
-- This procedure centralizes project creation logic and
-- ensures consistent project initialization.
--
-- The procedure is responsible for:
-- - creating project records
-- - validating basic workflow input
-- - standardizing project creation
-- - reducing duplicated SQL logic
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable business logic
-- - Workflow consistency
-- - Transaction-ready structure
-- - Centralized project creation
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_create_project (

    IN p_client_id BIGINT,

    IN p_project_name VARCHAR(255),

    IN p_project_code VARCHAR(100),

    IN p_project_description TEXT,

    IN p_project_status VARCHAR(100),

    IN p_priority_level VARCHAR(50),

    IN p_start_date DATE,

    IN p_due_date DATE,

    IN p_estimated_budget DECIMAL(15,2),

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_project_name IS NULL
    OR p_project_name = ''
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Project name cannot be empty.';

    END IF;

    -- =====================================================
    -- PROJECT CREATION
    -- =====================================================

    INSERT INTO projects (

        client_id,
        project_name,
        project_code,
        project_description,
        project_status,
        priority_level,
        start_date,
        due_date,
        estimated_budget,
        created_by

    )

    VALUES (

        p_client_id,
        p_project_name,
        p_project_code,
        p_project_description,
        p_project_status,
        p_priority_level,
        p_start_date,
        p_due_date,
        p_estimated_budget,
        p_created_by

    );

END //

DELIMITER ;