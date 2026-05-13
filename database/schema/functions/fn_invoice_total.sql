-- =========================================================
-- FUNCTION: fn_invoice_total
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Calculates the final invoice total amount using:
--
-- - subtotal amount
-- - tax amount
-- - discount amount
--
-- This function helps standardize invoice calculations
-- across the financial subsystem.
--
-- FORMULA
-- ---------------------------------------------------------
-- Final Total =
--
-- subtotal_amount
-- + tax_amount
-- - discount_amount
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Reusable financial calculation
-- - Centralized invoice logic
-- - Reporting compatibility
-- - Financial consistency support
--
-- =========================================================

DELIMITER //

CREATE FUNCTION fn_invoice_total (

    p_subtotal_amount DECIMAL(15,2),

    p_tax_amount DECIMAL(15,2),

    p_discount_amount DECIMAL(15,2)

)

RETURNS DECIMAL(15,2)

DETERMINISTIC

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_final_total DECIMAL(15,2);

    -- =====================================================
    -- CALCULATE FINAL TOTAL
    -- =====================================================

    SET v_final_total =

        (
            p_subtotal_amount
            + p_tax_amount
        )
        - p_discount_amount;

    -- =====================================================
    -- RETURN RESULT
    -- =====================================================

    RETURN v_final_total;

END //

DELIMITER ;