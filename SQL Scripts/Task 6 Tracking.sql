-- For each order, listing the last checkpoint on end time.

SELECT Order_ID, MAX(Checkpoint_Time) last_checkpoint
FROM ShipmentTracking
GROUP BY Order_ID;

SELECT Delay_Reason, COUNT(*) freq
FROM ShipmentTracking
WHERE Delay_Reason IS NOT NULL
GROUP BY Delay_Reason
ORDER BY freq DESC;

SELECT Order_ID, COUNT(*) delay_count
FROM ShipmentTracking
WHERE Delay_Reason IS NOT NULL
GROUP BY Order_ID
HAVING COUNT(*) > 2;
