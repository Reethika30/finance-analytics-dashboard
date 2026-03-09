CREATE TABLE IF NOT EXISTS revenue (
    date DATE, business_unit VARCHAR, product VARCHAR,
    revenue DECIMAL(12,2), customers INT
);
CREATE TABLE IF NOT EXISTS expenses (
    date DATE, business_unit VARCHAR, category VARCHAR, amount DECIMAL(12,2)
);
CREATE TABLE IF NOT EXISTS budget (
    business_unit VARCHAR, product VARCHAR, quarterly_budget DECIMAL(12,2)
);
