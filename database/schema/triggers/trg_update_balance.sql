-- =========================================================
-- TRIGGER: trg_update_balance
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Automatically updates account balances whenever new
-- ledger entries are inserted into the accounting system.
--
-- This trigger helps maintain:
-- - real-time balance synchronization
-- - accounting consistency
-- - automated financial calculations
--
-- OPERATIONS
-- ---------------------------------------------------------
-- After a ledger entry is created:
--
-- - matching account balance is updated
-- - debit and credit effects are applied
-- - transaction timestamps are synchronized
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial automation support
-- - Real-time accounting updates
-- - Event-driven balance management
-- - Reduced manual reconciliation
--
-- =========================================================

DELIMITER //

CREATE TRIGGER trg_update_balance

AFTER INSERT
ON ledger_entries

FOR EACH ROW

BEGIN

    -- =====================================================
    -- UPDATE ACCOUNT BALANCE
    -- =====================================================

    UPDATE account_balances

    SET

        current_balance =
            current_balance
            + NEW.debit_amount
            - NEW.credit_amount,

        last_transaction_at = NOW(),

        updated_at = NOW()

    WHERE account_name = NEW.account_name
    AND deleted_at IS NULL;

END //

DELIMITER ;