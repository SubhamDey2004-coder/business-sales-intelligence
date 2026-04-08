-- Revenue & Profit by Region

SELECT region,
       SUM(revenue) AS total_revenue,
       SUM(profit) AS total_profit
FROM sales
GROUP BY region;

-- Insight:
-- High revenue + low profit → problem region
-- Balanced → stable region

-- Top Customers

SELECT customer_id,
       SUM(revenue) AS total_revenue
FROM sales
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;

-- Insight:
-- Few customers = majority revenue → retention is critical

-- Most Profitable Products

SELECT sub_category,
         SUM(profit) as total_profit
FROM sales
GROUP BY sub_category
ORDER BY total_profit DESC;

-- Insight:
-- High profit → focus on marketing
-- Low profit → consider discontinuation or improvement

-- Loss-Making Products

SELECT sub_category,
         SUM(profit) as total_profit
FROM sales
GROUP BY sub_category
HAVING total_profit < 0;

-- Insight:
-- These are silent killers
-- Likely due to discounting or pricing

-- Discount Impact

SELECT discount_category,
         AVG(revenue) AS avg_revenue,
         AVG(profit) AS avg_profit
FROM sales
GROUP BY discount_category;

-- Insight:
-- High discount → high revenue but low/negative profit

-- Monthly Trend

SELECT order_month,
        order_month,
        SUM(revenue) AS total_revenue,
FROM sales
GROUP BY order_month
ORDER BY order_month;
