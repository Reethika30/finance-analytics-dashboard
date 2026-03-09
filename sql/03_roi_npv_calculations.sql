-- ROI by business unit
WITH revenue_agg AS (
    SELECT business_unit, SUM(revenue) AS total_revenue FROM revenue GROUP BY 1
),
expense_agg AS (
    SELECT business_unit, SUM(amount) AS total_expenses FROM expenses GROUP BY 1
)
SELECT
    r.business_unit,
    r.total_revenue,
    e.total_expenses,
    r.total_revenue - e.total_expenses AS net_profit,
    ROUND(((r.total_revenue - e.total_expenses) / NULLIF(e.total_expenses, 0)) * 100, 2) AS roi_percent
FROM revenue_agg r
JOIN expense_agg e ON r.business_unit = e.business_unit;

-- NPV calculation (discount rate = 8%, 12 month projection)
-- NPV = SUM(monthly_cashflow / (1 + 0.08/12)^month) - initial_investment
SELECT
    business_unit,
    SUM(monthly_net / POWER(1 + 0.00667, month_num)) AS npv_12_months
FROM (
    SELECT
        r.business_unit,
        ROW_NUMBER() OVER (PARTITION BY r.business_unit ORDER BY r.date) AS month_num,
        r.total_rev - COALESCE(e.total_exp, 0) AS monthly_net
    FROM (SELECT date, business_unit, SUM(revenue) AS total_rev FROM revenue GROUP BY 1,2) r
    LEFT JOIN (SELECT date, business_unit, SUM(amount) AS total_exp FROM expenses GROUP BY 1,2) e
        ON r.date = e.date AND r.business_unit = e.business_unit
) sub
GROUP BY business_unit;
