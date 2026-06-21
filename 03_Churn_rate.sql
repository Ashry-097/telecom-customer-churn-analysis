/* ============================================================
   Business Question: What is the overall customer churn rate?
   ============================================================ */
SELECT
	COUNT(*),
	SUM(CASE WHEN churn= 'Yes' Then 1 Else 0 END),
	ROUND(SUM(CASE WHEN churn= 'Yes' Then 1 Else 0 END) * 100.0 / COUNT(*),2) AS churn_rate_pct
FROM	telcomchurn
