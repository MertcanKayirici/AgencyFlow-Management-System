-- =========================================================
-- VIEW: vw_monthly_revenue
-- =========================================================
--
-- PURPOSE
-- ---------------------------------------------------------
-- Provides a monthly financial revenue reporting view
-- based on invoice and payment activity.
--
-- This view is designed for:
-- - financial dashboards
-- - revenue tracking
-- - accounting summaries
-- - monthly business analysis
--
-- The view aggregates:
-- - invoice totals
-- - payment totals
-- - outstanding balances
-- - monthly transaction statistics
--
-- DESIGN CONSIDERATIONS
-- ---------------------------------------------------------
-- - Aggregated financial reporting
-- - Time-based analytics support
-- - Dashboard optimization
-- - Revenue trend analysis
--
-- =========================================================

CREATE VIEW vw_monthly_revenue AS

SELECT

    YEAR(i.issue_date)
    AS revenue_year,

    MONTH(i.issue_date)
    AS revenue_month,

    COUNT(DISTINCT i.invoice_id)
    AS total_invoices,

    COUNT(DISTINCT p.payment_id)
    AS total_payments,

    COALESCE(SUM(i.total_amount), 0)
    AS total_invoice_amount,

    COALESCE(SUM(p.payment_amount), 0)
    AS total_payment_amount,

    (
        COALESCE(SUM(i.total_amount), 0) -
        COALESCE(SUM(p.payment_amount), 0)
    ) AS outstanding_balance,

    AVG(i.total_amount)
    AS average_invoice_amount,

    MAX(i.total_amount)
    AS highest_invoice_amount,

    MIN(i.total_amount)
    AS lowest_invoice_amount

FROM invoices i

LEFT JOIN payments p
ON i.invoice_id = p.invoice_id

WHERE
    i.is_active = TRUE
    AND i.deleted_at IS NULL

GROUP BY
    YEAR(i.issue_date),
    MONTH(i.issue_date)

ORDER BY
    revenue_year DESC,
    revenue_month DESC;