SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales WHERE YEAR(datetime)=2021
GROUP BY sales_channel ORDER BY total_revenue DESC;


SELECT cs.uid, c.name, SUM(cs.amount) AS total_spend
FROM clinic_sales cs JOIN customer c ON cs.uid=c.uid
WHERE YEAR(cs.datetime)=2021
GROUP BY cs.uid, c.name
ORDER BY total_spend DESC LIMIT 10;


WITH rev AS (
  SELECT DATE_FORMAT(datetime,'%Y-%m') AS month, cid,
         SUM(amount) AS revenue
  FROM clinic_sales WHERE YEAR(datetime)=2021
  GROUP BY month, cid
),
exp AS (
  SELECT DATE_FORMAT(datetime,'%Y-%m') AS month, cid,
         SUM(amount) AS expense
  FROM expenses WHERE YEAR(datetime)=2021
  GROUP BY month, cid
)
SELECT r.month, r.cid,
       COALESCE(r.revenue,0) AS revenue,
       COALESCE(e.expense,0) AS expense,
       (COALESCE(r.revenue,0)-COALESCE(e.expense,0)) AS profit,
       CASE WHEN (COALESCE(r.revenue,0)-COALESCE(e.expense,0))>=0
            THEN 'profitable' ELSE 'not-profitable' END AS status
FROM rev r LEFT JOIN exp e ON r.month=e.month AND r.cid=e.cid
ORDER BY r.month;


WITH profit AS (
  SELECT DATE_FORMAT(cs.datetime,'%Y-%m') AS month,
         cl.city, cs.cid, cl.clinic_name,
         SUM(cs.amount) AS revenue,
         RANK() OVER (
           PARTITION BY DATE_FORMAT(cs.datetime,'%Y-%m'), cl.city
           ORDER BY SUM(cs.amount) DESC
         ) AS rnk
  FROM clinic_sales cs JOIN clinics cl ON cs.cid=cl.cid
  WHERE YEAR(cs.datetime)=2021
  GROUP BY month, cl.city, cs.cid, cl.clinic_name
)
SELECT month, city, clinic_name, revenue
FROM profit WHERE rnk=1 ORDER BY month, city;


WITH profit AS (
  SELECT DATE_FORMAT(cs.datetime,'%Y-%m') AS month,
         cl.state, cs.cid, cl.clinic_name,
         SUM(cs.amount) AS revenue,
         DENSE_RANK() OVER (
           PARTITION BY DATE_FORMAT(cs.datetime,'%Y-%m'), cl.state
           ORDER BY SUM(cs.amount) ASC
         ) AS rnk
  FROM clinic_sales cs JOIN clinics cl ON cs.cid=cl.cid
  WHERE YEAR(cs.datetime)=2021
  GROUP BY month, cl.state, cs.cid, cl.clinic_name
)
SELECT month, state, clinic_name, revenue
FROM profit WHERE rnk=2 ORDER BY month, state;