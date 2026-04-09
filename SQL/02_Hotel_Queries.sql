-- =========================================
-- HOTEL MANAGEMENT QUERIES
-- =========================================

USE hotel_management;

-- =========================================
-- 1. Last booked room per user
-- =========================================
SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking
    FROM bookings
    GROUP BY user_id
) t 
ON b.user_id = t.user_id 
AND b.booking_date = t.last_booking;


-- =========================================
-- 2. Total billing per booking (Nov 2021)
-- =========================================
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-11-01'
  AND bc.bill_date < '2021-12-01'
GROUP BY bc.booking_id;


-- =========================================
-- 3. Bills > 1000 (Oct 2021)
-- =========================================
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING total_amount > 1000;


-- =========================================
-- 4. Most & Least ordered item per month
-- =========================================
WITH item_totals AS (
    SELECT 
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rnk_desc,
           RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rnk_asc
    FROM item_totals
)
SELECT month, item_id, total_qty, 'MOST' AS type
FROM ranked
WHERE rnk_desc = 1
UNION ALL
SELECT month, item_id, total_qty, 'LEAST' AS type
FROM ranked
WHERE rnk_asc = 1;


-- =========================================
-- 5. Second highest bill per month
-- =========================================
WITH bill_totals AS (
    SELECT 
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        b.user_id,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS total_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings b ON bc.booking_id = b.booking_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, b.user_id, bc.bill_id
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY month ORDER BY total_amount DESC) AS rnk
    FROM bill_totals
)
SELECT month, user_id, bill_id, total_amount
FROM ranked
WHERE rnk = 2;