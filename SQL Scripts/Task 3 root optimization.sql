-- calculating AVG delivery time, AVG traffic delay, AVG travel

SELECT r.Route_ID,
AVG(DATEDIFF(o.Actual_Delivery_Date,o.Order_Date)) AS Avg_Time,
AVG(r.Traffic_Delay_Min) AS Avg_Traffic
FROM Orders o
JOIN Routes r ON o.Route_ID=r.Route_ID
GROUP BY r.Route_ID;

SELECT Route_ID,
Distance_KM/Average_Travel_Time_Min AS Efficiency
FROM Routes;

SELECT Route_ID,
Distance_KM/Average_Travel_Time_Min AS Efficiency
FROM Routes
ORDER BY Efficiency ASC
LIMIT 3;

SELECT Route_ID,
COUNT(*) total,
SUM(CASE WHEN Delivery_Status='Delayed' THEN 1 ELSE 0 END) delay,
(SUM(CASE WHEN Delivery_Status='Delayed' THEN 1 ELSE 0 END)/COUNT(*))*100 delay_pct
FROM Orders
GROUP BY Route_ID
HAVING delay_pct > 20;