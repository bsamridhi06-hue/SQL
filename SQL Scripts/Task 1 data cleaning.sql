use logistic_project;
SELECT * FROM orders;
-- Remove duplicate orders
DELETE o1
FROM Orders o1
JOIN Orders o2
ON o1.Order_ID = o2.Order_ID
AND o1.Customer_ID > o2.Customer_ID;

-- Replace NULL traffic delay
UPDATE Routes r
JOIN (
SELECT Route_ID, AVG(Traffic_Delay_Min) avg_delay
FROM Routes
GROUP BY Route_ID
) a
ON r.Route_ID = a.Route_ID
SET r.Traffic_Delay_Min = a.avg_delay
WHERE r.Traffic_Delay_Min IS NULL;

-- Invalid records
SELECT *
FROM Orders
WHERE Actual_Delivery_Date < Order_Date;