-- delivery delay in days for each order
SELECT Order_ID,
DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS Delay_Days
FROM Orders;

SELECT Route_ID,
AVG(DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date)) AS Avg_Delay
FROM Orders
GROUP BY Route_ID
ORDER BY Avg_Delay DESC
LIMIT 10;

SELECT Order_ID, Warehouse_ID,
DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS Delay_Days,
RANK() OVER(PARTITION BY Warehouse_ID ORDER BY DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) DESC) AS Rank_Delay
FROM Orders;
