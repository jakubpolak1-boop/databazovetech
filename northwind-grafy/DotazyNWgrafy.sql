-- Mesačný vývoj tržieb (Line Chart graf)
SELECT order_month, total_revenue
FROM dbt_reporting.rpt_monthly_sales
ORDER BY order_month;

-- Tržby podľa kategórií produktov (Bar Chart graf)
SELECT category_name, total_revenue
FROM dbt_reporting.rpt_sales_by_category
ORDER BY total_revenue DESC;

-- Top 10 zákazníkov podľa obratu (Bar Chart graf)
SELECT customer_name, total_revenue
FROM dbt_reporting.rpt_top_customers
ORDER BY total_revenue DESC;