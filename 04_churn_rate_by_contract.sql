/* ============================================================
   Business Question: Does churn rate differ by contract type
   (Month-to-month, One year, Two year)?
   ============================================================ */
SELECT
	contract,
	COUNT(contract),
	ROUND(SUM(CASE WHEN churn= 'Yes' THEN 1 ELSE 0 END)* 100.0 / Count(*),2)
FROM telcomchurn
GROUP BY contract