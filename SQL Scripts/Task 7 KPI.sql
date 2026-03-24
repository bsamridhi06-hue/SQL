-- Average delivery delay per region (start_location).

SELECT r.Start_Location,
AVG(DATEDIFF(o.Actual_Delivery_Date,o.Expected_Delivery_Date)) avg_delay
FROM Orders o
JOIN Routes r ON o.Route_ID=r.Route_ID
GROUP BY r.Start_Location;

SELECT (SUM(CASE WHEN Delivery_Status='On Time' THEN 1 ELSE 0 END)/COUNT(*))*100 AS OnTimePct
FROM Orders;

SELECT Route_ID, AVG(Traffic_Delay_Min)
FROM Routes
GROUP BY Route_ID;