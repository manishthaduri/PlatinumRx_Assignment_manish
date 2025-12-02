-- Q1: . Find the revenue we got from each sales channel in a given year  
SELECT saleschannel, SUM(amount) AS total_revenue
FROM clinicsales
WHERE YEAR(datetime) = 2021
GROUP BY saleschannel
ORDER BY total_revenue DESC;


-- Q2:  Find top 10 the most valuable customers for a given year  
SELECT c.uid, c.name, SUM(cs.amount) AS total_spent
FROM clinicsales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- Q3: Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given 
year
WITH monthly_rev AS (
    SELECT MONTH(datetime) AS month, SUM(amount) AS revenue
    FROM clinicsales 
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
monthly_exp AS (
    SELECT MONTH(datetime) AS month, SUM(amount) AS expenses
    FROM expenses 
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT 
    COALESCE(r.month, e.month) AS month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expenses, 0) AS expenses,
    (COALESCE(r.revenue, 0) - COALESCE(e.expenses, 0)) AS profit,
    CASE 
        WHEN COALESCE(r.revenue, 0) > COALESCE(e.expenses, 0) THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM monthly_rev r
FULL OUTER JOIN monthly_exp e ON r.month = e.month
ORDER BY month;


-- Q4:  For each city find the most profitable clinic for a given month  
WITH clinic_profit AS (
    SELECT 
        cl.city,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinicsales cs
    JOIN clinics cl ON cs.cid = cl.cid
    LEFT JOIN expenses e ON cs.cid = e.cid 
        AND MONTH(cs.datetime) = MONTH(e.datetime)
    WHERE YEAR(cs.datetime) = 2021 AND MONTH(cs.datetime) = 9
    GROUP BY cl.city, cs.cid
)
SELECT city, cid, profit
FROM (
    SELECT city, cid, profit,
           ROW_NUMBER() OVER (PARTITION BY city ORDER BY profit DESC) as rn
    FROM clinic_profit
) ranked
WHERE rn = 1;


-- Q5: For each state find the second least profitable clinic for a given month 
WITH state_profit AS (
    SELECT 
        cl.state,
        cl.cid,
        cl.clinicname,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinics cl
    LEFT JOIN clinicsales cs ON cl.cid = cs.cid 
        AND MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    LEFT JOIN expenses e ON cl.cid = e.cid 
        AND MONTH(cs.datetime) = MONTH(e.datetime)
    WHERE YEAR(cs.datetime) = 2021 OR cs.cid IS NULL
    GROUP BY cl.state, cl.cid, cl.clinicname
)
SELECT state, cid, clinicname, profit
FROM (
    SELECT state, cid, clinicname, profit,
           ROW_NUMBER() OVER (PARTITION BY state ORDER BY profit ASC) as rn
    FROM state_profit
) ranked
WHERE rn = 2;

