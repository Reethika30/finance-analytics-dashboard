# 💰 Finance Analytics Dashboard

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Tableau](https://img.shields.io/badge/Tableau-E97627?style=for-the-badge&logo=tableau&logoColor=white)
![Snowflake](https://img.shields.io/badge/Snowflake-29B5E8?style=for-the-badge&logo=snowflake&logoColor=white)

## 🎯 Problem Statement
Finance teams need a unified view of revenue, expenses, ROI, and budget variance across business units — but data lives in spreadsheets and disconnected systems.

## 💡 Solution
A **SQL-powered finance analytics pipeline** using public financial data, calculating ROI, NPV, and LTV metrics, visualized in an interactive Tableau dashboard with drill-through from portfolio to department level.

## 🏗 Architecture
```
Public Financial Data (CSV)
    │
    ▼
Python (pandas) → Clean & Transform
    │
    ▼
SQL Transformations → ROI, NPV, LTV calculations
    │
    ▼
Tableau Dashboard → Executive Finance View
```

## 📁 Project Structure
```
├── data/
│   ├── revenue_data.csv
│   ├── expenses_data.csv
│   └── budget_data.csv
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_revenue_analysis.sql
│   ├── 03_roi_npv_calculations.sql
│   └── 04_budget_variance.sql
├── notebooks/
│   └── finance_analysis.py
├── dashboards/
│   └── dashboard_specs.md
└── README.md
```

## 📐 Financial Metrics
| Metric | Formula |
|--------|---------|
| ROI | (Net Profit / Cost of Investment) × 100 |
| NPV | Σ [Cash Flow / (1 + r)^t] - Initial Investment |
| LTV | Avg Revenue per Customer × Avg Lifespan |
| Budget Variance | (Actual - Budget) / Budget × 100 |

## 🚀 How to Run
```bash
pip install pandas numpy matplotlib seaborn
python notebooks/finance_analysis.py
```

## 📜 License
MIT
