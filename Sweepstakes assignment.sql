USE bakery;

#sweepstake_id & customer_id cleaning

Select * 
From customer_sweepstakes;

Select customer_id, count(customer_id)
From customer_sweepstakes
GROUP BY customer_id;

Select ï»¿sweepstake_id
From (Select customer_id, ï»¿sweepstake_id,
ROW_NUMBER () OVER(PARTITION BY customer_id) AS row_num
From customer_sweepstakes) AS customer_table
WHERE row_num > 1;

DELETE From customer_sweepstakes
WHERE ï»¿sweepstake_id IN (
Select ï»¿sweepstake_id
From (Select customer_id, ï»¿sweepstake_id,
ROW_NUMBER () OVER(PARTITION BY customer_id) AS row_num
From customer_sweepstakes) AS customer_table
WHERE row_num > 1);

ALTER TABLE customer_sweepstakes
CHANGE ï»¿sweepstake_id sweepstake_id int;

SELECT 
    *
FROM
    customer_sweepstakes;

#phone column cleaning

SELECT 
    phone
FROM
    customer_sweepstakes;

SELECT 
    phone, REGEXP_REPLACE(phone, '[-/()+]', '')
FROM
    customer_sweepstakes;

UPDATE customer_sweepstakes 
SET 
    phone = REGEXP_REPLACE(phone, '[-/()+]', '');

SELECT 
    phone
FROM
    customer_sweepstakes;

SELECT 
    phone,
    SUBSTRING(phone, 1, 3),
    SUBSTRING(phone, 4, 3),
    SUBSTRING(phone, 7, 4)
FROM
    customer_sweepstakes;
    
    SELECT 
    phone,
    CONCAT(SUBSTRING(phone, 1, 3),
            '-',
            SUBSTRING(phone, 4, 3),
            '-',
            SUBSTRING(phone, 7, 4))
FROM
    customer_sweepstakes
WHERE
    phone <> '';

UPDATE customer_sweepstakes 
SET 
    phone = CONCAT(SUBSTRING(phone, 1, 3),
            '-',
            SUBSTRING(phone, 4, 3),
            '-',
            SUBSTRING(phone, 7, 4))
WHERE
    phone <> '';
    
    SELECT 
    *
FROM
    customer_sweepstakes;
    
    #age column cleaning

SELECT 
    `Are you over 18?`
FROM
    customer_sweepstakes;

SELECT 
    `Are you over 18?`, LEFT(`Are you over 18?`, 1)
FROM
    customer_sweepstakes;

UPDATE customer_sweepstakes 
SET 
    `Are you over 18?` = LEFT(`Are you over 18?`, 1);

SELECT 
    *
FROM
    customer_sweepstakes;
    
#address column cleaning

Select address 
From customer_sweepstakes;

Select address, substring_index(address, ',', 1) AS street,
trim(substring_index(address, ',', -1)) AS state,
trim(substring_index(substring_index(address, ',', 2), ',', -1)) AS city
From customer_sweepstakes;

ALTER TABLE customer_sweepstakes
ADD COLUMN streets varchar(50) AFTER address;

ALTER TABLE customer_sweepstakes
ADD COLUMN city varchar(50) AFTER streets;

ALTER TABLE customer_sweepstakes
ADD COLUMN state varchar(50) AFTER city; 

Update customer_sweepstakes
Set streets = substring_index(address, ',', 1);

Update customer_sweepstakes
Set city = trim(substring_index(substring_index(address, ',', 2), ',', -1));

Update customer_sweepstakes
Set state = trim(substring_index(address, ',', -1));

Update customer_sweepstakes
Set state = upper(state);

Select *
From customer_sweepstakes;

ALTER TABLE customer_sweepstakes
DROP COLUMN address,
DROP COLUMN favorite_color;

#income column cleaning

Select income
From customer_sweepstakes;

Update customer_sweepstakes
Set income = Null 
WHERE income = '';

Update customer_sweepstakes
Set phone = Null
WHERE phone = '';

Select avg(income)
From customer_sweepstakes;

-- #birth_date column cleaning

SELECT 
    birth_date
FROM
    customer_sweepstakes;
    
SELECT 
    BirthDate,
    CASE
        WHEN
            BirthDate REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$'
        THEN
            DATE_FORMAT(STR_TO_DATE(BirthDate, '%m/%d/%Y'),
                    '%d-%m-%Y')
        WHEN
            BirthDate REGEXP '^[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}$'
        THEN
            DATE_FORMAT(STR_TO_DATE(BirthDate, '%Y/%d/%m'),
                    '%d-%m-%Y')
        ELSE 'Invalid Date Format'
    END AS Birth_Date
FROM
    customer_sweepstakes;
    
UPDATE customer_sweepstakes
SET BirthDate = CASE
        WHEN
            BirthDate REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$'
        THEN
            DATE_FORMAT(STR_TO_DATE(BirthDate, '%m/%d/%Y'),
                    '%d-%m-%Y')
        WHEN
            BirthDate REGEXP '^[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}$'
        THEN
            DATE_FORMAT(STR_TO_DATE(BirthDate, '%Y/%d/%m'),
                    '%d-%m-%Y')
        ELSE 'Invalid Date Format'
    END;
    
	SELECT 
		*
	FROM
		customer_sweepstakes;

Alter table customer_sweepstakes
Modify BirthDate date;

UPDATE customer_sweepstakes 
SET 
    BirthDate = STR_TO_DATE(BirthDate, '%d-%m-%Y');

SELECT 
    *
FROM
    customer_sweepstakes;
    
describe customer_sweepstakes;
    
-- COMPLETED. THANKS TO OUR MENTOR SIR ABBAS IMAMI