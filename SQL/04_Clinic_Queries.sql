-- 1. Find the revenue we got from each sales channel in a given year
SELECT sales_channel,
       SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2. Find top 10 the most valuable customers for a given year
SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10; 

-- 3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
WITH revenue AS (
    SELECT MONTH(datetime) AS month,
           SUM(amount) AS total_revenue
    FROM clinic_sales
    GROUP BY MONTH(datetime)
),
expense AS (
    SELECT MONTH(datetime) AS month,
           SUM(amount) AS total_expense
    FROM expenses
    GROUP BY MONTH(datetime)
)
SELECT r.month,
       r.total_revenue,
       e.total_expense,
       (r.total_revenue - e.total_expense) AS profit,
       CASE 
           WHEN (r.total_revenue - e.total_expense) > 0 THEN 'Profitable'
           ELSE 'Not Profitable'
       END AS status
FROM revenue r
JOIN expense e ON r.month = e.month; 

-- 4. For each city find the most profitable clinic for a given month
WITH profit_data AS (
    SELECT c.city,
           c.cid,
           SUM(cs.amount) - SUM(e.amount) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    JOIN expenses e ON c.cid = e.cid
    GROUP BY c.city, c.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM profit_data
)
SELECT *
FROM ranked
WHERE rnk = 1; 

-- 5. For each state find the second least profitable clinic for a given month
WITH profit_data AS (
    SELECT c.state,
           c.cid,
           SUM(cs.amount) - SUM(e.amount) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    JOIN expenses e ON c.cid = e.cid
    GROUP BY c.state, c.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profit_data
)
SELECT * FROM ranked WHERE rnk = 2;