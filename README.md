# us-candy-distribution-analytics
Pandas data cleaning, MySQL YoY &amp; shipping-SLA queries, and Power BI reporting for a US candy distributor.


# US Candy Distribution Sales & Operations Analytics

Multi-table sales and fulfillment analysis for a US candy distributor—cleaned in **Pandas**, queried with CTEs and window functions in **MySQL** (`candy_distribution`), and surfaced in **Power BI**.

## Workflow
1. **Cleaning (`python/`):** Standardize multi-table CSV exports, validate dates/keys, and prepare relational inputs.
2. **SQL Analytics (`sql/`):** Load into the `candy_distribution` MySQL database to compute KPIs, YoY growth, division/product margins, geographic concentration, shipping SLAs, and top customers.
3. **Visualization (`powerbi/`):** Connect Power BI to the local MySQL tables/views for interactive filtering and drill-downs.

## What the SQL Layer Covers
* **Executive KPIs:** Total revenue, gross profit, units sold, distinct orders, distinct customers, AOV, and profit margin (%).
* **Time & Growth:** Annual/monthly revenue & profit trends, peak periods, and YoY growth via `LAG()` CTEs.
* **Product & Division:** Revenue, units, gross profit, margin %, and revenue share (`SUM() OVER()`).
* **Geography:** Country, region, top/bottom states, and top 15 cities by revenue share.
* **Shipping & Customers:** Order/ship date validation (`ship_date < order_date`), delivery-day stats, shipping mode/region SLAs, and top 10 customers.

## Repository Structure
```text
us-candy-distribution-analytics/
├── README.md
├── .gitignore
├── data/
├── python/
├── sql/
│   ├── 01_schema_and_prep.sql
│   ├── 02_kpi_and_trends.sql
│   ├── 03_product_and_geo.sql
│   └── 04_shipping_and_customers.sql
└── powerbi/
