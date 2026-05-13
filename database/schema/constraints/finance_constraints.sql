-- =========================================================
-- FINANCE CONSTRAINTS
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Defines financial integrity constraints used by the
-- accounting and payment subsystems.
--
-- These constraints help protect:
-- - payment consistency
-- - invoice validity
-- - balance integrity
-- - financial accuracy
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Prevent invalid financial states
-- - Reduce inconsistent accounting data
-- - Improve transactional safety
-- - Enforce business rules at database level
--
-- =========================================================


-- =========================================================
-- PAYMENTS TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE payments

ADD CONSTRAINT chk_payments_positive_amount

CHECK (
    payment_amount > 0
);


ALTER TABLE payments

ADD CONSTRAINT chk_payments_transaction_fee

CHECK (
    transaction_fee >= 0
);


-- =========================================================
-- INVOICES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_total_amount

CHECK (
    total_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_paid_amount

CHECK (
    paid_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_subtotal_amount

CHECK (
    subtotal_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_tax_amount

CHECK (
    tax_amount >= 0
);


ALTER TABLE invoices

ADD CONSTRAINT chk_invoices_discount_amount

CHECK (
    discount_amount >= 0
);


-- =========================================================
-- ACCOUNT BALANCES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE account_balances

ADD CONSTRAINT chk_account_balances_current_balance

CHECK (
    current_balance >= 0
);


-- =========================================================
-- LEDGER ENTRIES TABLE CONSTRAINTS
-- =========================================================

ALTER TABLE ledger_entries

ADD CONSTRAINT chk_ledger_entries_debit_amount

CHECK (
    debit_amount >= 0
);


ALTER TABLE ledger_entries

ADD CONSTRAINT chk_ledger_entries_credit_amount

CHECK (
    credit_amount >= 0
);


ALTER TABLE ledger_entries

ADD CONSTRAINT chk_ledger_entries_single_side

CHECK (

    (
        debit_amount > 0
        AND credit_amount = 0
    )

    OR

    (
        credit_amount > 0
        AND debit_amount = 0
    )

);