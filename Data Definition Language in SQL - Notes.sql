--******************************* CREATE TABLE ************************

/* Create a new table called persons
with columns: id, person_name, birth_date, and phone */
use MyDatabase;
CREATE TABLE persons (
	id INT NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL
	CONSTRAINT pk_persons PRIMARY KEY (id)   --pk_persons is the name of primary key only visible to the DB
	)





--****************************** ALTER TABLE **********************************

-- Add a new column called email to the persons table
use MyDatabase;
ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL



--*************************** DROP COLUMN *********************************
--Drop column phone from the persons table
ALTER TABLE persons
DROP COLUMN phone




--************************* DELETE/DROP TABLE ************************
DROP TABLE persons
