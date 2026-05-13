-- =========================================================
-- PROCEDURE: sp_generate_invoice
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Generates a new invoice record for a client project.
--
-- This procedure centralizes invoice creation logic and
-- standardizes financial document generation.
--
-- The procedure is responsible for:
-- - creating invoice records
-- - calculating invoice totals
-- - initializing payment states
-- - ensuring financial consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial workflow standardization
-- - Reusable invoice generation logic
-- - Reporting compatibility
-- - Transaction-ready architecture
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_generate_invoice (

    IN p_client_id BIGINT,

    IN p_project_id BIGINT,

    IN p_invoice_number VARCHAR(100),

    IN p_invoice_status VARCHAR(100),

    IN p_issue_date DATE,

    IN p_due_date DATE,

    IN p_subtotal_amount DECIMAL(15,2),

    IN p_tax_amount DECIMAL(15,2),

    IN p_discount_amount DECIMAL(15,2),

    IN p_currency_code VARCHAR(10),

    IN p_invoice_notes TEXT,

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_total_amount DECIMAL(15,2);

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_subtotal_amount < 0
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Subtotal amount cannot be negative.';

    END IF;

    -- =====================================================
    -- CALCULATE TOTAL AMOUNT
    -- =====================================================

    SET v_total_amount =
        (p_subtotal_amount + p_tax_amount)
        - p_discount_amount;

    -- =====================================================
    -- INSERT INVOICE
    -- =====================================================

    INSERT INTO invoices (

        client_id,
        project_id,
        invoice_number,
        invoice_status,
        issue_date,
        due_date,
        subtotal_amount,
        tax_amount,
        discount_amount,
        total_amount,
        currency_code,
        invoice_notes,
        created_by

    )

    VALUES (

        p_client_id,
        p_project_id,
        p_invoice_number,
        p_invoice_status,
        p_issue_date,
        p_due_date,
        p_subtotal_amount,
        p_tax_amount,
        p_discount_amount,
        v_total_amount,
        p_currency_code,
        p_invoice_notes,
        p_created_by

    );

END //

DELIMITER ;