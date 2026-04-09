SELECT b.user_id, b.room_no AS last_booked_room
FROM bookings b
INNER JOIN (
  SELECT user_id, MAX(booking_date) AS latest_date
  FROM bookings GROUP BY user_id
) latest ON b.user_id = latest.user_id
        AND b.booking_date = latest.latest_date;


SELECT bc.booking_id, bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date)=2021 AND MONTH(bc.bill_date)=11
GROUP BY bc.booking_id, bc.bill_id;


SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date)=2021 AND MONTH(bc.bill_date)=10
GROUP BY bc.bill_id
HAVING bill_amount > 1000;


WITH monthly AS (
  SELECT DATE_FORMAT(bc.bill_date,'%Y-%m') AS month,
         i.item_name,
         SUM(bc.item_quantity) AS qty,
         RANK() OVER (PARTITION BY DATE_FORMAT(bc.bill_date,'%Y-%m')
                      ORDER BY SUM(bc.item_quantity) DESC) AS rk_most,
         RANK() OVER (PARTITION BY DATE_FORMAT(bc.bill_date,'%Y-%m')
                      ORDER BY SUM(bc.item_quantity) ASC) AS rk_least
  FROM booking_commercials bc
  JOIN items i ON bc.item_id = i.item_id
  WHERE YEAR(bc.bill_date)=2021
  GROUP BY month, i.item_name
)
SELECT month,
  MAX(CASE WHEN rk_most=1 THEN item_name END) AS most_ordered,
  MAX(CASE WHEN rk_least=1 THEN item_name END) AS least_ordered
FROM monthly GROUP BY month ORDER BY month;


WITH bill_totals AS (
  SELECT DATE_FORMAT(bc.bill_date,'%Y-%m') AS month,
         b.user_id, bc.bill_id,
         SUM(bc.item_quantity * i.item_rate) AS bill_amount,
         DENSE_RANK() OVER (
           PARTITION BY DATE_FORMAT(bc.bill_date,'%Y-%m')
           ORDER BY SUM(bc.item_quantity * i.item_rate) DESC
         ) AS rnk
  FROM booking_commercials bc
  JOIN items i ON bc.item_id = i.item_id
  JOIN bookings b ON bc.booking_id = b.booking_id
  WHERE YEAR(bc.bill_date)=2021
  GROUP BY month, b.user_id, bc.bill_id
)
SELECT month, user_id, bill_id, bill_amount
FROM bill_totals WHERE rnk=2 ORDER BY month;