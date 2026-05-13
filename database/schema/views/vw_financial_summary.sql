-- =========================================================
-- VIEW: vw_financial_summary
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a centralized financial reporting view for
-- invoices, payments, and outstanding balances.
--
-- This view is designed for:
-- - financial dashboards
-- - revenue analysis
-- - payment tracking
-- - invoice monitoring
--
-- The view combines:
-- - invoice information
-- - client information
-- - payment statistics
-- - remaining balances
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Financial reporting optimization
-- - Aggregated payment calculations
-- - Outstanding balance visibility
-- - Dashboard compatibility
--
-- =========================================================

CREATE VIEW vw_financial_summary AS

SELECT

    i.invoice_id,

    i.invoice_number,

    c.company_name AS client_company,

    p.project_name,

    i.invoice_status,

    i.issue_date,

    i.due_date,

    i.total_amount,

    COALESCE(SUM(pay.payment_amount), 0)
    AS total_paid_amount,

    (
        i.total_amount -
        COALESCE(SUM(pay.payment_amount), 0)
    ) AS remaining_balance,

    COUNT(pay.payment_id)
    AS payment_count,

    CASE
        WHEN (
            i.total_amount -
            COALESCE(SUM(pay.payment_amount), 0)
        ) <= 0
        THEN 'Paid'

        WHEN COALESCE(SUM(pay.payment_amount), 0) > 0
        THEN 'Partially Paid'

        ELSE 'Pending'
    END AS payment_summary_status,

    i.currency_code,

    i.created_at

FROM invoices i

INNER JOIN clients c
ON i.client_id = c.client_id

INNER JOIN projects p
ON i.project_id = p.project_id

LEFT JOIN payments pay
ON i.invoice_id = pay.invoice_id

WHERE
    i.is_active = TRUE
    AND i.deleted_at IS NULL

GROUP BY
    i.invoice_id,
    i.invoice_number,
    c.company_name,
    p.project_name,
    i.invoice_status,
    i.issue_date,
    i.due_date,
    i.total_amount,
    i.currency_code,
    i.created_at;