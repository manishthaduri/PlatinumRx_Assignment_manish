-- Q1:  For every user in the system, get the user_id and last booked room_no  
SELECT u.userid, b.roomno
FROM users u
LEFT JOIN bookings b ON u.userid = b.userid
WHERE (b.userid, b.bookingdate) IN (
    SELECT userid, MAX(bookingdate) 
    FROM bookings 
    GROUP BY userid
);

-- Q2:  Get booking_id and total billing amount of every booking created in November, 2021    
SELECT bc.bookingid, SUM(i.itemrate * bc.itemquantity) AS total_billing
FROM bookingcommercials bc
JOIN items i ON bc.itemid = i.itemid
JOIN bookings b ON bc.bookingid = b.bookingid
WHERE YEAR(b.bookingdate) = 2021 AND MONTH(b.bookingdate) = 11
GROUP BY bc.bookingid;

-- Q3: Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount 
>1000
SELECT bc.billid, SUM(i.itemrate * bc.itemquantity) AS bill_amount
FROM bookingcommercials bc
JOIN items i ON bc.itemid = i.itemid
WHERE YEAR(bc.billdate) = 2021 AND MONTH(bc.billdate) = 10
GROUP BY bc.billid
HAVING bill_amount > 1000;

-- Q4: Determine the most ordered and least ordered item of each month of year 2021 
WITH monthly_items AS (
    SELECT 
        MONTH(b.bookingdate) AS month_num,
        i.itemname,
        SUM(bc.itemquantity) AS total_qty,
        ROW_NUMBER() OVER (PARTITION BY MONTH(b.bookingdate) ORDER BY SUM(bc.itemquantity) DESC) as most_ordered,
        ROW_NUMBER() OVER (PARTITION BY MONTH(b.bookingdate) ORDER BY SUM(bc.itemquantity) ASC) as least_ordered
    FROM bookingcommercials bc
    JOIN bookings b ON bc.bookingid = b.bookingid
    JOIN items i ON bc.itemid = i.itemid
    WHERE YEAR(b.bookingdate) = 2021
    GROUP BY MONTH(b.bookingdate), i.itemname
)
SELECT month_num, itemname, total_qty,
    CASE 
        WHEN most_ordered = 1 THEN 'Most Ordered'
        WHEN least_ordered = 1 THEN 'Least Ordered'
    END AS rank_type
FROM monthly_items 
WHERE most_ordered = 1 OR least_ordered = 1
ORDER BY month_num;

-- Q5:  Find the customers with the second highest bill value of each month of year 2021  
WITH monthly_bills AS (
    SELECT 
        MONTH(bc.billdate) AS month_num,
        u.userid,
        u.name,
        SUM(i.itemrate * bc.itemquantity) AS total_bill,
        ROW_NUMBER() OVER (PARTITION BY MONTH(bc.billdate) ORDER BY SUM(i.itemrate * bc.itemquantity) DESC) as bill_rank
    FROM bookingcommercials bc
    JOIN bookings b ON bc.bookingid = b.bookingid
    JOIN users u ON b.userid = u.userid
    JOIN items i ON bc.itemid = i.itemid
    WHERE YEAR(bc.billdate) = 2021
    GROUP BY MONTH(bc.billdate), u.userid, u.name
)
SELECT month_num, userid, name, total_bill
FROM monthly_bills 
WHERE bill_rank = 2;
