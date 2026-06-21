/* ============================================================
   Step 1: Create the main table structure for the Telco
   Customer Churn dataset (before importing any data).
   ============================================================ */
CREATE TABLE TelcomChurn (
	customer_id		VARCHAR(20),
	gender			VARCHAR(20),
	senior_citizen	INTEGER,
	partner			VARCHAR(5),
	dependents		VARCHAR(5),
	tenure			INTEGER,
	phone_service	VARCHAR(5),
	multiple_lines	VARCHAR(25),
	internet_service VARCHAR(20),
	online_security	VARCHAR(25),
	online_backup	VARCHAR(25),
	device_protection VARCHAR(25),
	tech_support	VARCHAR(25),
	streaming_tv	VARCHAR(25),
	streaming_movies VARCHAR(25),
	contract		VARCHAR(25),
	paperless_billing VARCHAR(5),
	payment_method	VARCHAR(30),
	monthly_charges	NUMERIC(8,2),
	total_charges	VARCHAR(20),
	churn			VARCHAR(5)

);