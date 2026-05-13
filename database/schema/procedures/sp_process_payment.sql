-- =========================================================
-- PROCEDURE: sp_process_payment
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Processes financial payment operations using a
-- transaction-safe workflow.
--
-- This procedure is one of the core financial operations
-- inside the system and is responsible for:
--
-- - creating payment records
-- - generating ledger transactions
-- - creating ledger entries
-- - updating invoice balances
-- - maintaining financial consistency
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Transaction-safe architecture
-- - Rollback protection
-- - Financial consistency
-- - Reusable payment workflow
-- - Accounting-oriented structure
--
-- =========================================================

DELIMITER //

CREATE PROCEDURE sp_process_payment (

    IN p_invoice_id BIGINT,

    IN p_payment_reference VARCHAR(150),

    IN p_payment_method VARCHAR(100),

    IN p_payment_amount DECIMAL(15,2),

    IN p_currency_code VARCHAR(10),

    IN p_created_by BIGINT

)

BEGIN

    -- =====================================================
    -- VARIABLE DEFINITIONS
    -- =====================================================

    DECLARE v_invoice_total DECIMAL(15,2);

    DECLARE v_current_paid_amount DECIMAL(15,2);

    DECLARE v_remaining_balance DECIMAL(15,2);

    DECLARE v_ledger_transaction_id BIGINT;

    -- =====================================================
    -- ERROR HANDLER
    -- =====================================================

    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

    END;

    -- =====================================================
    -- START TRANSACTION
    -- =====================================================

    START TRANSACTION;

    -- =====================================================
    -- FETCH INVOICE DATA
    -- =====================================================

    SELECT
        total_amount,
        paid_amount

    INTO
        v_invoice_total,
        v_current_paid_amount

    FROM invoices

    WHERE invoice_id = p_invoice_id

    LIMIT 1;

    -- =====================================================
    -- CALCULATE REMAINING BALANCE
    -- =====================================================

    SET v_remaining_balance =
        v_invoice_total - v_current_paid_amount;

    -- =====================================================
    -- VALIDATION
    -- =====================================================

    IF p_payment_amount > v_remaining_balance
    THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Payment exceeds remaining invoice balance.';

    END IF;

    -- =====================================================
    -- INSERT PAYMENT
    -- =====================================================

    INSERT INTO payments (

        invoice_id,
        payment_reference,
        payment_method,
        payment_status,
        payment_amount,
        currency_code,
        payment_date,
        created_by

    )

    VALUES (

        p_invoice_id,
        p_payment_reference,
        p_payment_method,
        'Completed',
        p_payment_amount,
        p_currency_code,
        NOW(),
        p_created_by

    );

    -- =====================================================
    -- INSERT LEDGER TRANSACTION
    -- =====================================================

    INSERT INTO ledger_transactions (

        payment_id,
        invoice_id,
        transaction_reference,
        transaction_type,
        transaction_status,
        transaction_date,
        total_amount,
        currency_code,
        created_by

    )

    VALUES (

        LAST_INSERT_ID(),
        p_invoice_id,
        CONCAT('TXN-', UUID()),
        'Payment',
        'Completed',
        NOW(),
        p_payment_amount,
        p_currency_code,
        p_created_by

    );

    -- =====================================================
    -- STORE LEDGER TRANSACTION ID
    -- =====================================================

    SET v_ledger_transaction_id = LAST_INSERT_ID();

    -- =====================================================
    -- INSERT DEBIT ENTRY
    -- =====================================================

    INSERT INTO ledger_entries (

        ledger_transaction_id,
        entry_type,
        account_name,
        debit_amount,
        credit_amount,
        entry_description,
        created_by

    )

    VALUES (

        v_ledger_transaction_id,
        'Debit',
        'Cash Account',
        p_payment_amount,
        0,
        'Cash received from payment.',
        p_created_by

    );

    -- =====================================================
    -- INSERT CREDIT ENTRY
    -- =====================================================

    INSERT INTO ledger_entries (

        ledger_transaction_id,
        entry_type,
        account_name,
        debit_amount,
        credit_amount,
        entry_description,
        created_by

    )

    VALUES (

        v_ledger_transaction_id,
        'Credit',
        'Accounts Receivable',
        0,
        p_payment_amount,
        'Invoice payment processed.',
        p_created_by

    );

    -- =====================================================
    -- UPDATE INVOICE PAID AMOUNT
    -- =====================================================

    UPDATE invoices

    SET
        paid_amount =
            paid_amount + p_payment_amount,

        is_paid =
            CASE
                WHEN (
                    paid_amount + p_payment_amount
                ) >= total_amount
                THEN TRUE
                ELSE FALSE
            END,

        updated_at = NOW()

    WHERE invoice_id = p_invoice_id;

    -- =====================================================
    -- COMMIT TRANSACTION
    -- =====================================================

    COMMIT;

END //

DELIMITER ;