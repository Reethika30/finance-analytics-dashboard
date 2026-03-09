-- Monthly revenue by business unit and product
SELECT
    date_trunc('month', date) AS month,
    business_unit,
    product,
    SUM(revenue) AS total_revenue,
    SUM(customers) AS total_customers,
    SUM(revenue) / NULLIF(SUM(customers), 0) AS revenue_per_customer
FROM revenue
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;
