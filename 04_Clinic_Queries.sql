SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

SELECT 
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


SELECT 
    m.month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    (COALESCE(r.revenue, 0) - COALESCE(e.expense, 0)) AS profit,
    CASE 
        WHEN (COALESCE(r.revenue, 0) - COALESCE(e.expense, 0)) > 0 
        THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM 
    (SELECT 1 AS month UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION 
     SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION 
     SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12) m
LEFT JOIN 
    (SELECT 
         MONTH(datetime) AS month,
         SUM(amount) AS revenue
     FROM clinic_sales
     WHERE YEAR(datetime) = 2021
     GROUP BY MONTH(datetime)) r
ON m.month = r.month
LEFT JOIN 
    (SELECT 
         MONTH(datetime) AS month,
         SUM(amount) AS expense
     FROM expenses
     WHERE YEAR(datetime) = 2021
     GROUP BY MONTH(datetime)) e
ON m.month = e.month
ORDER BY m.month;



SELECT city, cid, profit
FROM (
    SELECT 
        cl.city,
        cl.cid,
        (COALESCE(SUM(cs.amount),0) - COALESCE(SUM(ex.amount),0)) AS profit,
        RANK() OVER (PARTITION BY cl.city ORDER BY 
            (COALESCE(SUM(cs.amount),0) - COALESCE(SUM(ex.amount),0)) DESC
        ) AS rnk
    FROM clinics cl
    LEFT JOIN clinic_sales cs 
        ON cl.cid = cs.cid AND MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    LEFT JOIN expenses ex 
        ON cl.cid = ex.cid AND MONTH(ex.datetime) = 9 AND YEAR(ex.datetime) = 2021
    GROUP BY cl.city, cl.cid
) t
WHERE rnk = 1;



SELECT state, cid, profit
FROM (
    SELECT 
        cl.state,
        cl.cid,
        (COALESCE(SUM(cs.amount),0) - COALESCE(SUM(ex.amount),0)) AS profit,
        RANK() OVER (PARTITION BY cl.state ORDER BY 
            (COALESCE(SUM(cs.amount),0) - COALESCE(SUM(ex.amount),0)) ASC
        ) AS rnk
    FROM clinics cl
    LEFT JOIN clinic_sales cs 
        ON cl.cid = cs.cid AND MONTH(cs.datetime) = 9 AND YEAR(cs.datetime) = 2021
    LEFT JOIN expenses ex 
        ON cl.cid = ex.cid AND MONTH(ex.datetime) = 9 AND YEAR(ex.datetime) = 2021
    GROUP BY cl.state, cl.cid
) t
WHERE rnk = 2;