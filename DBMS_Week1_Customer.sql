-- DBMS WEEK 1 ASSIGNMENT
-- CUSTOMER CRUD OPERATIONS

-- 1. CREATE CUSTOMER TABLE

CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    Customer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15) NOT NULL,
    Gender ENUM('Male','Female','Not_specified') NOT NULL,
    Age INT,
    Customer_type ENUM('Premier','Normal','Below Average') NOT NULL,
    Address TEXT NOT NULL,
    Created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 2. INSERT 15 CUSTOMER RECORDS

INSERT INTO customer
(Customer_Name, Email, Phone, Gender, Age, Customer_type, Address)
VALUES
('Sanjay','sanjay@gmail.com','9876543210','Male',26,'Normal','Erode'),
('Mayandi Raja','mayandiraja@gmail.com','9876543211','Male',29,'Premier','Thiruppur'),
('Franklin Paul','franklinpaul@gmail.com','9876543212','Male',35,'Premier','Erode'),
('Aravindh','aravindh@gmail.com','9876543213','Male',24,'Normal','Coimbatore'),
('Bala Chandu','balachandu@gmail.com','9876543214','Male',82,'Below Average','Salem'),
('Bhavan','bhavan@gmail.com','9876543215','Male',31,'Normal','Thiruppur'),
('Sathya Moorthi','sathyamoorthi@gmail.com','9876543216','Male',45,'Premier','Erode'),
('Gokul S','gokuls@gmail.com','9876543217','Male',38,'Below Average','Thiruppur'),
('Gokul E','gokule@gmail.com','9876543218','Male',27,'Normal','Chennai'),
('Santhosh Kumar','santhoshkumar@gmail.com','9876543219','Male',42,'Normal','Erode'),
('Suresh','suresh@gmail.com','9876543220','Male',88,'Below Average','Coimbatore'),
('Tharuraj','tharuraj@gmail.com','9876543221','Male',33,'Premier','Thiruppur'),
('Dinesh','dinesh@gmail.com','9876543222','Male',52,'Normal','Salem'),
('Kalith','kalith@gmail.com','9876543223','Male',28,'Premier','Erode'),
('Sakthivel','sakthivel@gmail.com','9876543224','Male',67,'Below Average','Thiruppur');


-- 3. SELECT ALL CUSTOMERS

SELECT * FROM customer;


-- 4. SELECT CUSTOMERS FROM ERODE

SELECT *
FROM customer
WHERE Address = 'Erode';


-- 5. SELECT PREMIER CUSTOMERS

SELECT *
FROM customer
WHERE Customer_type = 'Premier';


-- 6. SELECT MALE CUSTOMERS FROM ERODE

SELECT *
FROM customer
WHERE Gender = 'Male'
AND Address = 'Erode';


-- 7. SELECT FEMALE, THIRUPPUR, NORMAL CUSTOMERS

SELECT *
FROM customer
WHERE Gender = 'Female'
AND Address = 'Thiruppur'
AND Customer_type = 'Normal';


-- 8. UPDATE AGE TO 34 WHERE CUSTOMER ID = 10

UPDATE customer
SET Age = 34
WHERE customer_id = 10;


-- 9. UPDATE CUSTOMER ADDRESS

UPDATE customer
SET Address = 'Thiruppur'
WHERE customer_id = 10;


-- 10. UPDATE CUSTOMER TYPE

UPDATE customer
SET Customer_type = 'Premier'
WHERE customer_id = 10;


-- 11. DELETE CUSTOMERS WHOSE AGE IS ABOVE 80

DELETE FROM customer
WHERE Age > 80;


-- 12. DELETE CUSTOMER BY SPECIFIC ID

DELETE FROM customer
WHERE customer_id = 15;


-- 13. DELETE BELOW AVERAGE CUSTOMERS

DELETE FROM customer
WHERE Customer_type = 'Below Average';