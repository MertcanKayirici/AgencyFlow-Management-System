-- =========================================================
-- TEST: BALANCE CONSISTENCY
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Validates financial consistency between invoices,
-- payments, ledger entries, and account balances.
--
-- This test ensures:
-- - invoice balances are correct
-- - payments match accounting records
-- - ledger calculations remain synchronized
-- - account balances stay consistent
--
-- TEST COVERAGE
-- ---------------------------------------------------------
-- - invoice payment totals
-- - outstanding balances
-- - debit/credit consistency
-- - account synchronization
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial integrity validation
-- - Accounting consistency testing
-- - Reporting reliability
-- - Automated financial verification
--
-- =========================================================


-- =========================================================
-- TEST 1
-- VERIFY INVOICE PAYMENT TOTALS
-- =========================================================

SELECT

    i.invoice_id,

    i.invoice_number,

    i.total_amount,

    i.paid_amount,

    COALESCE(SUM(p.payment_amount), 0)
    AS calculated_payment_total,

    (
        i.total_amount -
        COALESCE(SUM(p.payment_amount), 0)
    ) AS calculated_remaining_balance

FROM invoices i

LEFT JOIN payments p
ON i.invoice_id = p.invoice_id

GROUP BY
    i.invoice_id,
    i.invoice_number,
    i.total_amount,
    i.paid_amount;


-- =========================================================
-- TEST 2
-- VERIFY ACCOUNT BALANCE CONSISTENCY
-- =========================================================

SELECT

    account_name,

    SUM(debit_amount) AS total_debits,

    SUM(credit_amount) AS total_credits,

    (
        SUM(debit_amount)
        - SUM(credit_amount)
    ) AS calculated_balance

FROM ledger_entries

GROUP BY account_name;


-- =========================================================
-- TEST 3
-- VERIFY PAID INVOICE STATUS
-- =========================================================

SELECT

    invoice_id,

    invoice_number,

    total_amount,

    paid_amount,

    is_paid

FROM invoices

WHERE

    (
        paid_amount >= total_amount
        AND is_paid = FALSE
    )

    OR

    (
        paid_amount < total_amount
        AND is_paid = TRUE
    );


-- =========================================================
-- TEST 4
-- VERIFY NEGATIVE BALANCE ISSUES
-- =========================================================

SELECT *

FROM account_balances

WHERE current_balance < 0;


-- =========================================================
-- TEST COMPLETED
-- =========================================================
--
-- Expected results:
--
-- - No inconsistent invoice states
-- - No negative balances
-- - Debit/credit values remain synchronized
-- - Financial reporting remains accurate
--
-- =========================================================