/* ============================================================
   Business Question: Are newer customers (low tenure) more
   likely to churn than long-term customers?
   ============================================================ */
WITH tenure_period AS(
	SELECT
		churn,
		CASE
			WHEN tenure <= 12 THEN '0-12 months'
			WHEN tenure <= 24 THEN '13-24 months'
			WHEN tenure <= 48 THEN '25-48 months'
			WHEN tenure >= 49 THEN '+49 months'
		END	AS tenure_group
	FROM telcomchurn
)
SELECT
	tenure_group,
	count(*),
	ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)*100.0/count(*),2)
FROM tenure_period
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0-12 months' THEN 1
        WHEN '13-24 months' THEN 2
        WHEN '25-48 months' THEN 3
        ELSE 4
    END