/* Highest Payment Method to churn */
SELECT 
	payment_method,
	Count(payment_method),
	ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)*100.0 / COUNT(payment_method),2)
FROM telcomchurn
GROUP BY payment_method