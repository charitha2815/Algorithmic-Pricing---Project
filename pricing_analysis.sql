-- Category-Level Pricing & Revenue Performance (CTE + Window Functions)
WITH CategoryMonthlyMetrics AS (
    SELECT 
        product_category_name,
        month_year,
        COUNT(*) AS total_transactions,
        ROUND(AVG(unit_price), 2) AS avg_unit_price,
        ROUND(AVG(comp_1), 2) AS avg_competitor_price,
        SUM(qty) AS total_units_sold,
        ROUND(SUM(total_price), 2) AS monthly_revenue
    FROM retail_pricing
    GROUP BY product_category_name, month_year
)
SELECT 
    product_category_name,
    month_year,
    avg_unit_price,
    avg_competitor_price,
    ROUND(avg_unit_price - avg_competitor_price, 2) AS price_gap_vs_competitor,
    total_units_sold,
    monthly_revenue,
    LAG(monthly_revenue) OVER (
        PARTITION BY product_category_name 
        ORDER BY month_year
    ) AS prev_month_revenue,
    RANK() OVER (
        PARTITION BY month_year 
        ORDER BY monthly_revenue DESC
    ) AS category_revenue_rank
FROM CategoryMonthlyMetrics
ORDER BY month_year, category_revenue_rank;
