
/* ============================================================
   Business Question: Which customers paid above the average
   monthly charge for their contract type, and still churned?
   Uses a correlated subquery for per-group comparison.
   Note: this shows correlation only — it does not prove that
   price was the cause of churn.
   ============================================================ */
SELECT
	customer_id,
	contract,
	monthly_charges,
	churn
FROM telcomchurn t1
WHERE monthly_charges > (
	SELECT AVG(monthly_charges)
	FROM telcomchurn t2
	WHERE t2.contract = t1.contract
)
AND churn='Yes'