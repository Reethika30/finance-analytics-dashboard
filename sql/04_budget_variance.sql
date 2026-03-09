-- Budget variance analysis
WITH actuals AS (
    SELECT business_unit, product, SUM(revenue) AS actual_revenue
    FROM revenue GROUP BY 1, 2
)
SELECT
    a.business_unit,
    a.product,
    a.actual_revenue,
    b.quarterly_budget,
    a.actual_revenue - b.quarterly_budget AS variance_dollars,
    ROUND(((a.actual_revenue - b.quarterly_budget) / NULLIF(b.quarterly_budget, 0)) * 100, 2) AS variance_percent,
    CASE
        WHEN a.actual_revenue >= b.quarterly_budget THEN 'Over Budget'
        WHEN a.actual_revenue >= b.quarterly_budget * 0.9 THEN 'On Track'
        ELSE 'Under Budget'
    END AS budget_status
FROM actuals a
JOIN budget b ON a.business_unit = b.business_unit AND a.product = b.product;
