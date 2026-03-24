-- Find the top 3 warehouses with the highest average processing time
SELECT Warehouse_ID, Processing_Time_Min FROM Warehouses ORDER BY Processing_Time_Min DESC LIMIT 3;

-- Calculate total vs. delayed shipments for each warehouse.
SELECT Warehouse_ID, COUNT(*) total, SUM(CASE WHEN Delivery_Status='Delayed' THEN 1 ELSE 0 END) delay FROM Orders
GROUP BY Warehouse_ID;
-- Use CTEs to find bottleneck warehouses where processing time > global averege.

WITH avg_time AS ( SELECT AVG(Processing_Time_Min) avg_val FROM Warehouses ) SELECT * FROM Warehouses, avg_time
WHERE Processing_Time_Min > avg_val;

-- Rank warehouses based on on-time delivery percentage.

SELECT Warehouse_ID, SUM(CASE WHEN Delivery_Status='On Time' THEN 1 ELSE 0 END)/COUNT(*)*100 AS OnTime,
RANK() OVER(ORDER BY SUM(CASE WHEN Delivery_Status='On Time' THEN 1 ELSE 0 END)/COUNT(*) DESC) rnk FROM Orders
GROUP BY Warehouse_ID;