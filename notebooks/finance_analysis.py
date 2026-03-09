"""
Finance Analytics Pipeline
Calculates ROI, NPV, LTV, and budget variance from financial datasets.
"""
import pandas as pd
import numpy as np

# Load data
revenue = pd.read_csv('data/revenue_data.csv', parse_dates=['date'])
expenses = pd.read_csv('data/expenses_data.csv', parse_dates=['date'])
budget = pd.read_csv('data/budget_data.csv')

# === ROI by Business Unit ===
rev_agg = revenue.groupby('business_unit')['revenue'].sum().reset_index()
exp_agg = expenses.groupby('business_unit')['amount'].sum().reset_index()
roi_df = rev_agg.merge(exp_agg, on='business_unit')
roi_df['net_profit'] = roi_df['revenue'] - roi_df['amount']
roi_df['roi_percent'] = ((roi_df['net_profit'] / roi_df['amount']) * 100).round(2)
print("=== ROI by Business Unit ===")
print(roi_df.to_string(index=False))

# === NPV Calculation (8% annual discount rate, monthly) ===
discount_rate = 0.08 / 12
monthly_rev = revenue.groupby(['date', 'business_unit'])['revenue'].sum().reset_index()
monthly_exp = expenses.groupby(['date', 'business_unit'])['amount'].sum().reset_index()
monthly = monthly_rev.merge(monthly_exp, on=['date', 'business_unit'], how='left').fillna(0)
monthly['net_cashflow'] = monthly['revenue'] - monthly['amount']
monthly['month_num'] = monthly.groupby('business_unit').cumcount() + 1
monthly['pv'] = monthly['net_cashflow'] / (1 + discount_rate) ** monthly['month_num']
npv = monthly.groupby('business_unit')['pv'].sum().reset_index()
npv.columns = ['business_unit', 'npv']
print("\n=== NPV by Business Unit (8% annual rate) ===")
print(npv.to_string(index=False))

# === Customer LTV ===
ltv = revenue.groupby('product').agg(
    avg_revenue_per_customer=('revenue', lambda x: x.sum() / revenue.loc[x.index, 'customers'].sum()),
    avg_monthly_customers=('customers', 'mean')
).reset_index()
ltv['estimated_annual_ltv'] = ltv['avg_revenue_per_customer'] * 12
print("\n=== Customer LTV by Product ===")
print(ltv.to_string(index=False))

# === Budget Variance ===
actuals = revenue.groupby(['business_unit', 'product'])['revenue'].sum().reset_index()
variance = actuals.merge(budget, on=['business_unit', 'product'])
variance['variance_dollars'] = variance['revenue'] - variance['quarterly_budget']
variance['variance_percent'] = ((variance['variance_dollars'] / variance['quarterly_budget']) * 100).round(2)
print("\n=== Budget Variance ===")
print(variance.to_string(index=False))

print("\n✅ Finance analysis complete. Ready for Tableau visualization.")
