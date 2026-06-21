/* ============================================================
   Business Question: Who are the top 5 highest-paying
   customers within each contract type?
   ============================================================ */
WITH Ranked_contract AS(
SELECT
	customer_id,
	contract,
	monthly_charges,
	DENSE_RANK() OVER(PARTITION BY contract ORDER BY monthly_charges DESC) AS rank_in_contract
FROM telcomchurn
)
SELECT
	customer_id,
	contract,
	monthly_charges,
	rank_in_contract
FROM Ranked_contract
WHERE rank_in_contract <= 5;