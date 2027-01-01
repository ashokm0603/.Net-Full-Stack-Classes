use sqlserverDB;

Select * from Banks;
Select * from Accounts;
Select * from Branchs;

Insert Into Accounts(accountNo, holderName, phone) Values
	(98745,'rajesh',4561230789),
	(98746,'shiva',6561230789),
	(98747,'druwa',7551230789),
	(98748,'prajwal',8569230789),
	(98749,'ganesh',8561232789);

-- display holdername , phone , accountNo, bankName, branchName, IFSC Code 
-- Inner join 
SELECT a.accountNo, a.holderName, a.phone, b.bankName, b1.branchName, b1.IFSCCode
FROM Accounts a
INNER JOIN Banks b
ON a.bankId=b.bankId
INNER JOIN Branchs b1
ON a.branchId=b1.branchId;


-- Right join 
SELECT a.accountNo, a.holderName, a.phone , b.bankName
From Banks b
RIGHT JOIN Accounts a
ON a.bankId=b.bankId;


-- full join 
SELECT a.accountNo, a.holderName, a.phone , b.bankName
From Banks b
FULL OUTER JOIN Accounts a
ON a.bankId=b.bankId;

-- CROSS join  -> Returns the Cartesain product of two tables or more tables
SELECT a.accountNo, a.holderName, a.phone , b.bankName , b1.branchName
From Banks b
CROSS JOIN Accounts a
CROSS JOIN Branchs b1;



-- Projections -> projecting required columns instand of entire table 
SELECT accountNo ACCOUNT_NUMBER , holderName HOLDER_NAME , phone as PHONE_NAME
FROM Accounts;


SELECT * FROM EMPLOYEES;
SELECT * FROM Departments;

-- group BY 

SELECT e.City ,d.DeptName , 
		SUM(e.Salary) as TOTAL_SALARY,
		AVG(e.Salary) as AVG_SAL,
		MAX(e.Salary) as MAX_SAL,
		MIN(e.Salary) as MIN_SAL,
		COUNT(e.City) as COUNT_OF_EMPS
FROM EMPLOYEES e
INNER JOIN Departments d
ON e.DId=d.DeptId
GROUP BY d.DeptName , e.City ;


-- WAQTD all deptnames and total salary of each dept who's dept's total salary taking more than 200000
SELECT D.DeptName,SUM(E.Salary) AS TOTL_SALARY
FROM  EMPLOYEES E 
INNER JOIN Departments D
ON D.DeptId = E.DId
WHERE E.Salary>60000
GROUP BY D.DeptName
HAVING SUM(E.Salary) > 50000;


-- TOP
SELECT TOP 3 * 
FROM  EMPLOYEES ;


SELECT * 
FROM  EMPLOYEES 
ORDER BY EmpName ASC;

-- off set and display number of next records 
SELECT * 
FROM EMPLOYEES 
ORDER BY EmpName ASC
OFFSET 5 ROWS
FETCH NEXT 2 ROWS ONLY;

-- SUB QUERY 
SELECT * 
FROM  EMPLOYEES 
Where Salary=(
	SELECT MAX(Salary) 
	FROM EMPLOYEES 
	WHERE Salary <(
			SELECT MAX(Salary) 
			FROM EMPLOYEES
			));

-- create table without primary key
CREATE TABLE students(stdId int , name varchar(25), rollNo varchar(25));


-- Clustered index 
CREATE CLUSTERED INDEX IX_stdD
ON students(stdId);

-- NON Clustered index 
CREATE NONCLUSTERED INDEX IXX_stdID
ON students(stdId);

-- unqiue Index
CREATE UNIQUE INDEX IX_ROLLNO
ON students(rollNo);

-- composite index
CREATE  INDEX IX_name_rollNo
ON students(name,rollNo);


Select * FROM EMPLOYEES
where DId=1001 AND  Salary>60000

-- filter index 
CREATE INDEX XI_HighSalary
ON EMPLOYEES(salary)
where DId=1001 AND  Salary>60000;


CREATE TABLE COLLEGE (
    college_id INT,
    college_name VARCHAR(100),
    location VARCHAR(100),
    phone_no BIGINT,
    university VARCHAR(100)
);

INSERT INTO COLLEGE (college_id, college_name, location, phone_no, university) VALUES
(1, 'ABC Engineering College', 'Vijayawada', 9876543210, 'JNTUK'),
(2, 'XYZ College of Engineering', 'Guntur', 9876543211, 'JNTUK'),
(3, 'Sri Chaitanya College', 'Hyderabad', 9876543212, 'Osmania University'),
(4, 'Narayana College', 'Nellore', 9876543213, 'SV University'),
(5, 'Andhra Engineering College', 'Tirupati', 9876543214, 'SV University'),
(6, 'Krishna University College', 'Machilipatnam', 9876543215, 'Krishna University'),
(7, 'Vignan Engineering College', 'Guntur', 9876543216, 'JNTUK'),
(8, 'Loyola College', 'Vijayawada', 9876543217, 'Krishna University'),
(9, 'RVR Engineering College', 'Guntur', 9876543218, 'JNTUK'),
(10, 'KLU College', 'Vaddeswaram', 9876543219, 'KLU'),
(11, 'Siddhartha College', 'Vijayawada', 9876543220, 'Krishna University'),
(12, 'Andhra University College', 'Visakhapatnam', 9876543221, 'Andhra University'),
(13, 'Gayatri Engineering College', 'Visakhapatnam', 9876543222, 'JNTUGV'),
(14, 'Aditya Engineering College', 'Surampalem', 9876543223, 'JNTUK'),
(15, 'Pragati Engineering College', 'Surampalem', 9876543224, 'JNTUK'),
(16, 'Bapatla Engineering College', 'Bapatla', 9876543225, 'JNTUK'),
(17, 'Gudlavalleru Engineering College', 'Gudlavalleru', 9876543226, 'JNTUK'),
(18, 'PVP Siddhartha College', 'Vijayawada', 9876543227, 'Krishna University'),
(19, 'SRKR Engineering College', 'Bhimavaram', 9876543228, 'JNTUK'),
(20, 'Vishnu Institute of Technology', 'Bhimavaram', 9876543229, 'JNTUK'),
(21, 'GIET College', 'Rajahmundry', 9876543230, 'JNTUK'),
(22, 'Raghu Engineering College', 'Visakhapatnam', 9876543231, 'JNTUGV'),
(23, 'Anil Neerukonda Institute', 'Visakhapatnam', 9876543232, 'JNTUGV'),
(24, 'MVR College', 'Paritala', 9876543233, 'JNTUK'),
(25, 'KBN College', 'Vijayawada', 9876543234, 'Krishna University'),
(26, 'DVR College', 'Kanchikacherla', 9876543235, 'JNTUK'),
(27, 'NRI Institute of Technology', 'Agiripalli', 9876543236, 'JNTUK'),
(28, 'Amrita College', 'Amaravati', 9876543237, 'Amrita University'),
(29, 'SRM University', 'Amaravati', 9876543238, 'SRM University'),
(30, 'VIT AP University', 'Amaravati', 9876543239, 'VIT'),
(31, 'QIS College', 'Ongole', 9876543240, 'JNTUK'),
(32, 'PACE Institute', 'Ongole', 9876543241, 'JNTUK'),
(33, 'Dhanekula Institute', 'Ganguru', 9876543242, 'JNTUK'),
(34, 'LBR College', 'Mylavaram', 9876543243, 'JNTUK'),
(35, 'KITS College', 'Guntur', 9876543244, 'JNTUK'),
(36, 'Chalapathi Institute', 'Guntur', 9876543245, 'Acharya Nagarjuna University'),
(37, 'Hindu College', 'Guntur', 9876543246, 'Acharya Nagarjuna University'),
(38, 'Montessori College', 'Vijayawada', 9876543247, 'Krishna University'),
(39, 'PB Siddhartha College', 'Vijayawada', 9876543248, 'Krishna University'),
(40, 'Vasireddy Venkatadri Institute', 'Nambur', 9876543249, 'JNTUK'),
(41, 'Madanapalle Institute', 'Madanapalle', 9876543250, 'JNTUA'),
(42, 'Annamacharya Institute', 'Rajampet', 9876543251, 'JNTUA'),
(43, 'SV Engineering College', 'Tirupati', 9876543252, 'JNTUA'),
(44, 'MITS College', 'Madanapalle', 9876543253, 'JNTUA'),
(45, 'G Pullaiah College', 'Kurnool', 9876543254, 'JNTUA'),
(46, 'RGM Engineering College', 'Nandyal', 9876543255, 'JNTUA'),
(47, 'KSRM College', 'Kadapa', 9876543256, 'JNTUA'),
(48, 'VEMU Institute', 'Puttur', 9876543257, 'JNTUA'),
(49, 'Sri Venkateswara College', 'Tirupati', 9876543258, 'SV University'),
(50, 'JNTU College', 'Anantapur', 9876543259, 'JNTUA');


CREATE  INDEX XI_loc_uni
ON COLLEGE(university,location);

-- Explain Execution plan 
SET SHOWPLAN_TEXT ON;
GO
SELECT * From COLLEGE
WHERE university='JNTUA' AND location='Kadapa';
GO
SET SHOWPLAN_TEXT OFF;
GO


SELECT * From EMPLOYEES 
Where City='vijayawada';

ALTER TABLE EMPLOYEES ADD EMPRole varchar(20);
SELECT * From EMPLOYEES ;
ALTER TABLE EMPLOYEES DROP COLUMN  EMPRole;

-- ALTER DATABASE MyDB REMOVE FILE MyFile;

-- drop index 
DROP  INDEX IX_stdD ON students;

BEGIN TRANSACTION;
UPDATE EMPLOYEES 
SET Salary=Salary+5000
WHERE EmpId=103;

COMMIT;

ROLLBACK;


Alter table Accounts Add balance int check(balance>=0);
UPDATE Accounts 
SET balance=0 WHERE balance IS NULL;

Select * from Accounts;

BEGIN TRY
	BEGIN TRANSACTION ;

	UPDATE Accounts
	SET balance=balance-1000
	WHERE accountNo=78946;

	IF @@ROWCOUNT=0
		THROW 50001,'Insufficient balance',1;

	UPDATE Accounts 
	SET balance=balance+1000
	WHERE accountNo=78945;
	
	IF @@ROWCOUNT=0
		THROW 50002,'Receiver not found',2;

	COMMIT;
END TRY 
BEGIN CATCH
	IF @@ROWCOUNT=0
		ROLLBACK;
	THROW;
END CATCH;



Select * from Accounts;

-- create View 
CREATE VIEW AccountDetails AS
SELECT holderName , phone , balance 
FROM Accounts
WHERE balance>0;



INSERT INTO Accounts VALUES
	(45520,'sai',5647891230,102,1008,52220),
	(45521,'shannu',5647891530,102,1008,125),
	(45522,'rao',5647891232,102,1008,64521),
	(45523,'reddy',5647899230,102,1008,2500);

--  display View records 
SELECT * FROM AccountDetails;


-- Modify view 
ALTER VIEW AccountDetails AS
SELECT holderName , phone , balance, bankId
FROM Accounts;

--DELETE VIEW 
DROP VIEW AccountDetails






CREATE TABLE course(
		courseId int primary key,
		cName varchar(20));


-- cascading Example 
CREATE TABLE condidates(
		iD int primary key ,
		name varchar(20),
		address varchar(25),
		email varchar(25),
		courseId int ,
		FOREIGN KEY (courseId) REFERENCES course(courseId)
		ON DELETE CASCADE
		ON UPDATE CASCADE);

INSERT INTO course values 
	(100,'Java FSD'),
	(101,'Python FSD'),
	(102,'MERN FSD'),
	(103,'.NET FSD');

INSERT INTO condidates values
	(10, 'ravi','guntur','ravi@gmail.com',103),
	(11, 'ravi kumar','guntur','ravi@gmail.com',102),
	(12, 'kumar','guntur','ravi@gmail.com',103),
	(13, 'sai','guntur','ravi@gmail.com',101),
	(14, 'teja','guntur','ravi@gmail.com',103),
	(15, 'reddy','guntur','ravi@gmail.com',100),
	(16, 'ramu','guntur','ravi@gmail.com',102),
	(17, 'sonu','guntur','ravi@gmail.com',101),
	(18, 'kumari','guntur','ravi@gmail.com',103);



SELECT * FROM course;
SELECT * FROM condidates;

DELETE FROM course where courseId=102;
UPDATE course SET courseId=1003 where courseId=103;



-- triggers 
CREATE TABLE SalaryAudit(
		AuditID INT PRIMARY KEY IDENTITY(1,1),
		empid int ,
		oldSalary DECIMAL(10,2),
		newSalary DECIMAL(10,2),
		modifiedAt DATETIME DEFAULT GETDATE()
	);

CREATE TABLE emp(
	empid int primary key,
	empName varchar(25),
	Salary Decimal(10,2)
	);


INSERT INTO emp (empid, empName, Salary)
VALUES
(1, 'Ramesh', 25000.00),
(2, 'Suresh', 30000.00),
(3, 'Mahesh', 28000.00),
(4, 'Kiran', 35000.00),
(5, 'Arjun', 40000.00),
(6, 'Priya', 32000.00),
(7, 'Anil', 45000.00),
(8, 'Rahul', 38000.00),
(9, 'Sneha', 42000.00),
(10, 'Kavya', 29000.00),
(11, 'Vijay', 50000.00),
(12, 'Manoj', 27000.00),
(13, 'Divya', 36000.00),
(14, 'Rajesh', 55000.00),
(15, 'Pooja', 31000.00),
(16, 'Naveen', 48000.00),
(17, 'Swathi', 33000.00),
(18, 'Harish', 60000.00),
(19, 'Keerthi', 37000.00),
(20, 'Ajay', 44000.00);

INSERT INTO SalaryAudit (empid, oldSalary, newSalary)
VALUES
(1, 20000, 25000),
(2, 25000, 30000),
(3, 23000, 28000),
(4, 30000, 35000),
(5, 35000, 40000);

SELECT * FROM emp;
SELECT * FROM SalaryAudit;

UPDATE emp set Salary=70000 where empid=1;



CREATE TRIGGER trg_SalaryUpdates
		ON emp
		AFTER UPDATE 
		AS
		BEGIN 
		 SET NOCOUNT ON;   -- suppresses affected row count message 

		 INSERT INTO SalaryAudit(empid, oldSalary, newSalary)

		 SELECT I.empid ,D.Salary,I.Salary
		 FROM inserted I
		 INNER JOIN deleted D 
		 ON I.empid=D.empid
		 WHERE I.Salary IS DISTINCT FROM D.Salary;
END;


SELECT GETDATE() as ToDaydate;
SELECT YEAR(GETDATE()) as toyear;
SELECT MONTH(GETDATE()) as tomonth;
SELECT DAY(GETDATE()) as today;
SELECT DATEADD(DAY,10, GETDATE()) as updateDate;
SELECT DATEDIFF(DAY,'2026-12-31','2027-12-31') as diff;