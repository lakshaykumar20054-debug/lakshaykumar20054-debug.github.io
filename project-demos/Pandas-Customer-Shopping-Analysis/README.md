# Customer Shopping Behaviour Analysis — Interactive Demo

This GitHub Pages dashboard analyses the **first 1,000 transaction lines** from the UCI Online Retail dataset. It is a genuine-source sample, not a random sample and not the full 541,909-row workbook.

## Live dashboard
https://lakshaykumar20054-debug.github.io/project-demos/Pandas-Customer-Shopping-Analysis/

## Features
- KPI cards: net sales, known customers, valid invoices and average order value.
- Daily revenue trend, country contribution and top products.
- Country filter, product search and reset controls.
- Product-level detail table.
- Responsive dark analytics layout.

## Metric definitions
- Net sales = Quantity × UnitPrice, after excluding cancellations, non-positive quantities and non-positive unit prices.
- Customers = distinct non-empty CustomerID values in eligible rows.
- Orders = distinct non-cancelled InvoiceNo values in eligible rows.
- Average order value = net sales / distinct eligible invoices.
- All currency values are GBP (£). These are transaction-line sample metrics, not full-dataset or current-period business results.

## Data source and limitations
Chen, D. (2015). *Online Retail* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33. Licensed under CC BY 4.0. Dataset period: 1 Dec 2010–9 Dec 2011, UK-based non-store online retailer. This demo reads the first 1,000 source rows from the project's CSV. Some rows are cancellations, and some customer IDs may be missing. Customer behaviour findings are historical and should not be generalized to today's market.

## Python analysis
The companion repository includes a Pandas RFM workflow using the full official workbook when downloaded:
https://github.com/lakshaykumar20054-debug/Pandas-Customer-Shopping-Analysis
