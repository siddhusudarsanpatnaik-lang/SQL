-- 1. Revenue per sales channel (2021)
SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2. Top 10 customers (2021)
SELECT cs.uid, c.name, SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY cs.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Month-wise revenue, expense, profit
WITH revenue AS (
    SELECT DATE_FORMAT(datetime, '%Y-%m') AS month, SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY month
),
expenses_cte AS (
    SELECT DATE_FORMAT(datetime, '%Y-%m') AS month, SUM(amount) AS total_expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY month
)
SELECT r.month, r.total_revenue, e.total_expense,
       (r.total_revenue - e.total_expense) AS profit,
       CASE WHEN (r.total_revenue - e.total_expense) > 0 THEN 'PROFIT'
            ELSE 'LOSS' END AS status
FROM revenue r
JOIN expenses_cte e ON r.month = e.month;

-- 4. Most profitable clinic per city (Nov 2021)
WITH clinic_profit AS (
    SELECT c.city, cs.cid,
           SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e 
        ON cs.cid = e.cid 
        AND DATE_FORMAT(cs.datetime, '%Y-%m') = DATE_FORMAT(e.datetime, '%Y-%m')
    WHERE DATE_FORMAT(cs.datetime, '%Y-%m') = '2021-11'
    GROUP BY c.city, cs.cid
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT city, cid, profit
FROM ranked
WHERE rnk = 1;

-- 5. Second least profitable clinic per state (Nov 2021)
WITH clinic_profit AS (
    SELECT c.state, cs.cid,
           SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e 
        ON cs.cid = e.cid 
        AND DATE_FORMAT(cs.datetime, '%Y-%m') = DATE_FORMAT(e.datetime, '%Y-%m')
    WHERE DATE_FORMAT(cs.datetime, '%Y-%m') = '2021-11'
    GROUP BY c.state, cs.cid
),
ranked AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM clinic_profit
)
SELECT state, cid, profit
FROM ranked
WHERE rnk = 2;