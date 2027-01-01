-- create database
Create database sqlserverDB;
-- use Database
USE sqlserverDB;

-- create department and employee table 
CREATE TABLE Departments(DeptId INT PRIMARY KEY, DeptName varchar(50) NOT NULL);
CREATE TABLE EMPLOYEES(
		EmpId INT Primary key, 
		EmpName varchar(25) not null, 
		Email varchar(25) unique, 
		Salary DECIMAL(10,2), 
		City Varchar(50) Default 'Bangalore', 
		DId INT 
		FOREIGN KEY(DId)
		REFERENCES Departments(DeptId)
		);

INSERT INTO Departments Values
		(1001,'Sales'),
		(1002,'R&D'),
		(1003,'Accounts'),
		(1004,'Marking');
		
INSERT INTO EMPLOYEES(EmpId, EmpName,Email, City, DId) Values
		(106,'maramma','maramma@gmail.com','gudivada',1001),
		(108,'subhaya','subhaya@gmail.com','kochi',1002),
		(107,'seenu','seenu@gmail.com','chennai',1001),
		(109,'jonus','jonus@gmail.com','guntur',1004);

SELECT * FROM Departments;
SELECT * FROM EMPLOYEES;





CREATE TABLE Banks(
		bankId INT Primary key,
		bankName varchar(50) not null,
		establishDate date);



CREATE TABLE Branchs(
	branchId INT primary key,
	branchName varchar(30) not null,
	IFSCCode varchar(10) unique,
	manager Varchar(25) not null ,
	bankId INT 
	FOREIGN KEY(bankId)
		REFERENCES Banks(bankId));



CREATE TABLE Accounts(
		accountNo int primary key,
		holderName varchar(25) not null,
		phone Varchar(10) check(phone NOT LIKE '%[^0-9]%' AND len(phone)=10),
		bankId Int 
			FOREIGN KEY(bankId)
				REFERENCES Banks(bankId),
		branchId Int 
			FOREIGN KEY(branchId)
				REFERENCES Branchs(branchId) 
		);
-- describing tables 
EXEC sp_help  banks;
EXEC sp_help  branchs;
EXEC sp_help  accounts;


DROP TABLE Accounts;



-- data format MM-DD-YYYY    or YYYY-MM-DD
INSERT INTO Banks Values
	(101,'IDFC','05-25-2000'),
	(102,'HDFC','1999-02-04'),
	(103,'KOTAK','02-25-2000'),
	(104,'Andra bank','09-25-2000');

INSERT INTO Branchs Values
	(1001, 'vijayawada','SBI0001241','ram',100),
	(1002, 'vijayawada','HDFC000102','ravi',102),
	(1003, 'vijayawada','HDFC000103','raghu',102),
	(1004, 'bangalore','SBI0001243','sai',100),
	(1005, 'Devanahalli','KAK001204','rani',103),
	(1006, 'kochi','IDFC11247','brundha',101),
	(1007, 'guntur','AND001251','teja',104),
	(1008, 'gudivada','AND001245','babu',104);

INSERT INTO Accounts(accountNo, holderName, phone, bankId, branchId) values
	(78945, 'mahesh babu', '9874561230',100,1001),
	(78946, 'prabhas', '9874561451',104,1008),
	(78947, 'ravi teja', '8874561230',100,1001),
	(78948, 'Rajesh', '7874561230',102,1003),
	(78949, 'gopi', '8864561230',101,1006);
	

Select * from branchs;




-- Update - modeify records 
UPDATE accounts  SET phone='7546891203';

UPDATE accounts  SET phone='7546891456', holderName='gopi chandh' Where accountNo=78949;

-- delete - remove records 
DELETE FROM accounts WHERE accountNo=78945;
DELETE FROM Branchs WHERE branchId=1001;    -- not possible to delete because another table have reference of branchId

Select * from banks;
Select * from accounts;

SELECT * FROM Banks
	WHERE establishDate BETWEEN '2000-01-01' AND '2000-12-31';
	
-- between operator
SELECT * FROM EMPLOYEES 
	WHERE Salary BETWEEN 60000 AND 90000;


-- checks whether a values exists in a given list
SELECT * FROM EMPLOYEES 
	WHERE City  IN  ('kochi','guntur','chennai');

-- checks whether a values Not exists in a given list
SELECT * FROM EMPLOYEES 
	WHERE City NOT IN  ('kochi','guntur','chennai');

-- Like operator used for patteren Matching
		-- A%     -> Starts with A
		-- %a     ->Ends with a
		-- %av%    ->contains av 
		-- _a%     ->second chactor is a
		-- ____    ->Exactly four characters 


SELECT * FROM EMPLOYEES ;

SELECT * FROM EMPLOYEES 
	WHERE EmpName LIKE '_____';

SELECT * FROM EMPLOYEES 
	WHERE EmpName LIKE '%sai%';

SELECT * FROM EMPLOYEES 
	WHERE Salary IS NULL;

	
SELECT * FROM EMPLOYEES 
	WHERE Salary IS NOT NULL;

-- logical Operators 
SELECT * FROM EMPLOYEES 
	WHERE Salary>50000 AND Salary<90000;


SELECT * FROM EMPLOYEES 
WHERE City='guntur' or City='chennai';

SELECT * FROM EMPLOYEES 
WHERE Not City='guntur';

-- Order By , distinct and top  
SELECT * FROM EMPLOYEES ;
-- order by
SELECT * FROM EMPLOYEES 
ORDER BY Salary ASC ;

SELECT * FROM EMPLOYEES 
ORDER BY Salary DESC ;

-- distinct 
SELECT DISTINCT City FROM EMPLOYEES ;


