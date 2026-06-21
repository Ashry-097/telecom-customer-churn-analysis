/* ============================================================
   Step 2: Data Quality Checks
   - Check for duplicate customer_id values
   - Check for NULLs in the tenure column
   - Check distinct values in the churn column
   ============================================================ */SELECT
	telcomchurn.customer_id,
	COUNT(*)
FROM	public.telcomchurn

GROUP BY telcomchurn.customer_id
HAVING COUNT(*)>1
--check for null values
SELECT
	COUNT(*)
FROM
	public.telcomchurn
WHERE telcomchurn.tenure IS NULL

--check if there's error values
SELECT DISTINCT churn 
FROM public.telcomchurn