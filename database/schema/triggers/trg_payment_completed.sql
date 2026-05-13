-- =========================================================
-- TRIGGER: trg_payment_completed
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically updates invoice payment information after
-- a successful payment record is inserted.
--
-- This trigger helps maintain:
-- - financial consistency
-- - invoice synchronization
-- - real-time payment tracking
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a payment is created:
--
-- - invoice paid amount is recalculated
-- - invoice payment status is updated
-- - invoice timestamps are synchronized
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Event-driven financial updates
-- - Automated invoice synchronization
-- - Reduced manual update operations
-- - Accounting consistency support
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_payment_completed

AFTER INSERT
ON payments

FOR EACH ROW

BEGIN

    -- =====================================================
    -- UPDATE INVOICE PAYMENT INFORMATION
    -- =====================================================

    UPDATE invoices

    SET

        paid_amount = (

            SELECT
                COALESCE(SUM(payment_amount), 0)

            FROM payments

            WHERE invoice_id = NEW.invoice_id
            AND deleted_at IS NULL

        ),

        is_paid = CASE

            WHEN (

                SELECT
                    COALESCE(SUM(payment_amount), 0)

                FROM payments

                WHERE invoice_id = NEW.invoice_id
                AND deleted_at IS NULL

            ) >= total_amount

            THEN TRUE

            ELSE FALSE

        END,

        updated_at = NOW()

    WHERE invoice_id = NEW.invoice_id;

END //

DELIMITER ;