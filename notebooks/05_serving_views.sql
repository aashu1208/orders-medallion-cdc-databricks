%sql
-- 1. Daily Revenue KPIs View
CREATE OR REPLACE VIEW orders_medallion.v_daily_revenue_kpis AS
SELECT 
    order_date, 
    total_orders, 
    gross_revenue, 
    dod_revenue_diff,
    cancelled_amount
FROM orders_medallion.gold_daily_revenue
ORDER BY order_date DESC;

-- 2. Top Customers View
CREATE OR REPLACE VIEW orders_medallion.v_top_customers AS
SELECT 
    customer_id, 
    order_count, 
    total_spend
FROM orders_medallion.gold_customer_summary
ORDER BY total_spend DESC
LIMIT 10;

-- Verify
SELECT * FROM orders_medallion.v_daily_revenue_kpis;
SELECT * FROM orders_medallion.v_top_customers;