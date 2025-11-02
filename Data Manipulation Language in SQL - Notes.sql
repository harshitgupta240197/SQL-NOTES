-- *************************** INSERT INTO ********************************
-- MANUAL DATA ENTRY ********************
INSERT INTO customers (id, first_name, country, score)
VALUES
	(6, 'Yug', 'India', 1000),
	(7, 'Ching', 'China', 500)

	

-- ************************* INSERT USING SELECT *************
	
-- Copy data from customers table into persons

INSERT INTO persons (id, person_name, birth_date, phone)
SELECT
	id,
	first_name,
	NULL, -- Since we do not have a date column and it allows NULL
	'Unknown' -- Since we do not have a phone column but it does not allow NULL
FROM customers

