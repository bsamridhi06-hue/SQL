-- Rank agents (per route) by on-time delivery percentage

SELECT Agent_ID, Route_ID, On_Time_Percentage,
RANK() OVER(PARTITION BY Route_ID ORDER BY On_Time_Percentage DESC) rnk
FROM DeliveryAgents;

SELECT *
FROM DeliveryAgents
WHERE On_Time_Percentage < 80;

-- Top 5 vs Bottom 5
SELECT AVG(Avg_Speed_KM_HR)
FROM (SELECT Avg_Speed_KM_HR FROM DeliveryAgents ORDER BY On_Time_Percentage DESC LIMIT 5) t;

SELECT AVG(Avg_Speed_KM_HR)
FROM (SELECT Avg_Speed_KM_HR FROM DeliveryAgents ORDER BY On_Time_Percentage ASC LIMIT 5) t;