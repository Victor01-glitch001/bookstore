CREATE TABLE BOOKS(
ISBN VARCHAR (15) PRIMARY KEY NOT NULL,
TITLE VARCHAR (100) NOT NULL,
AUTHOR VARCHAR (100),
GENRE VARCHAR (50),
YEAR_OF_PUBLICATION DATE);

CREATE TABLE CUSTOMERES(
CUST_ID VARCHAR (10) PRIMARY KEY NOT NULL,
CUST_NAME VARCHAR (100) NOT NULL,
EMAIL VARCHAR (100),
HOME_ADDRESS VARCHAR (100),
PHONE_NO VARCHAR (11)
);

CREATE TABLE PURCHASES(
PURC_ID VARCHAR (10) PRIMARY KEY NOT NULL,
ISBN VARCHAR (15) FOREIGN KEY REFERENCES BOOKS (ISBN),
CUST_ID VARCHAR (10) FOREIGN KEY REFERENCES CUSTOMERES (CUST_ID),
UNIT_PRICE FLOAT,
QUANTITY INT,
PURC_DATE DATE );

SELECT * FROM BOOKS;
SELECT * FROM CUSTOMERES;
SELECT * FROM PURCHASES;

INSERT INTO BOOKS
VALUES
('1233214566545', 'The lady is mine', 'Francine Rivers', 'Christian Romance', '2021'),
('000123321991', 'Bridge to Haven', 'Francine Rivers', 'Christian Romance', '2019'),
('9335446553221', 'Harry Potter', 'J.K Rowling', 'Fiction', '1997'),
('3321111234512', 'How to make friends and influence people', 'Dale Carnegie', 'Self help', '1936'),
('3321111234523', 'Eat that frog', 'Brian Tracy', 'Self help', '2001');

INSERT INTO CUSTOMERES
VALUES
('CUST01', 'Magic Johnson', 'magicjohnson123@gmail.com', 'Ohio', '23312343321'),
('CUST02', 'O.C Philips', 'ocphilips98@gmail.com', 'Los Angeles', '44453221233'),
('CUST03', 'Tim Butler', 'timmybutler@gmail.com', 'Brooklyn', '67754556789');

INSERT INTO PURCHASES
VALUES
('PURC001', '3321111234523', 'CUST02', 12.00, 2, '2025-05-11'),
('PURC002', '3321111234523', 'CUST03', 12.00, 1, '2025-05-22'),
('PURC003', '9335446553221', 'CUST01', 10.50, 1, '2025-05-30'),
('PURC004', '3321111234523', 'CUST02', 08.00, 3, '2025-05-12');

--We are adding a new column(Gender) to the customers table
ALTER TABLE  CUSTOMERES
ADD GENDER VARCHAR(10);

--we will add values into the GENDER column
UPDATE CUSTOMERES
SET GENDER = 'Male'
WHERE CUST_ID = 'CUST01'

UPDATE CUSTOMERS
SET GENDER = 'Male'
WHERE CUST_ID = 'CUST02'

UPDATE CUSTOMERS
SET GENDER = 'Male'
WHERE CUST_ID = 'CUST03'



--we will insert 3 more rows to our books table
INSERT INTO CUSTOMERES
VALUES
('CUST06', 'kehinde Fola', 'kkkfolad316@gmail.com', 'Bayelsa', '11223344556', 'Female'),
('CUST07', 'Philimon Ttius', 'phili2titus@yahoo.com', 'Benin', '22110033291', 'Male'),
('CUST08', 'Sandra Jimmy', 'sandybaby214@gmail.com', 'Abuja',  '99221100883', 'Female');

--we are adding a new column(EDITION) to the books table
ALTER TABLE BOOKS
ADD EDITION INT;

--we will add values into the edition column
UPDATE BOOKS
SET EDITION = 7
WHERE ISBN = '1233214566545'

UPDATE BOOKS
SET EDITION = 5
WHERE ISBN = '000123321991'

UPDATE BOOKS
SET EDITION = 5
WHERE ISBN = '9335446553221'

UPDATE BOOKS 
SET EDITION = 6
WHERE ISBN = '3321111234512'

UPDATE BOOKS
SET EDITION = 5
WHERE ISBN = '3321111234523'

--we will add 2 more rows to our books table
INSERT INTO BOOKS
VALUES
('2020118367812', 'Godzilla', 'J.K Simons', 'Fiction', '2000-04-03', 5),
('1093762670353', 'Lord of the Rings', 'O.E Victor', 'Fiction', '2001-12-09', 6);

