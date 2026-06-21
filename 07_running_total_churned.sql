/* ============================================================
    Business Question: How does the number of churned customers
   accumulate as tenure increases?
   ============================================================ */
WITH cumulative_tenure AS(
SELECT
    tenure,
    COUNT(*) AS churned_at_this_tenure
FROM telcomchurn
WHERE churn = 'Yes'
GROUP BY tenure
ORDER BY tenure
)
SELECT 
	tenure,
	churned_at_this_tenure,
	SUM(churned_at_this_tenure) OVER(ORDER BY tenure) AS running_total_churned
FROM cumulative_tenure