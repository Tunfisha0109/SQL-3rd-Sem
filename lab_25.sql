
					--Part –> A:

--1. Implement scalar function to return "Welcome to DBMS Lab".

	CREATE OR ALTER FUNCTION FN_DBMS
	()
	RETURNS VARCHAR(100)
	AS
	BEGIN 
		RETURN 'Welcome to DBMS Lab';
	END

	SELECT DBO.FN_DBMS()

--2. Implement scalar function to calculate simple interest.

	CREATE OR ALTER FUNCTION FN_INTEREST
	(
		@P DECIMAL(4,2),
		@R DECIMAL(4,2),
		@T DECIMAL(4,2)
	)
	RETURNS DECIMAL(4,2)
	AS
	BEGIN
		RETURN (@P * @R * @T)/100;
	END

	SELECT DBO.FN_INTEREST(10.00,2.00,5.00)

--3. Implement scalar function to find difference in days between two dates.

	CREATE OR ALTER FUNCTION FN_DATE_DIFF
	(@D1 DATE , @D2 DATE)
	RETURNS INT
	AS
	BEGIN
		RETURN DATEDIFF(DAY , @D1 , @D2)
	END

	SELECT DBO.FN_DATE_DIFF('2024-01-01' , '2026-01-01')

--4. Implement scalar function to check whether number is odd or even.

	CREATE OR ALTER FUNCTION FN_ODD_EVEN
	(@N1 INT)
	RETURNS VARCHAR(50)
	AS
	BEGIN
		DECLARE @RESULT VARCHAR(50)
		IF @N1%2 = 0
			SET @RESULT = 'EVEN'
		ELSE
			SET @RESULT = 'ODD'

		RETURN @RESULT
	END

	SELECT DBO.FN_ODD_EVEN(147)

--5. Implement scalar function to print numbers from 1 to N.

	CREATE OR ALTER FUNCTION FN_NUM
	(@N INT)
	RETURNS VARCHAR(100)
	AS
	BEGIN
		DECLARE @I INT =1
		DECLARE @RESULT VARCHAR(100) = ' ' 

		WHILE @I <= @N
		BEGIN
			SET @RESULT = @RESULT + CAST(@I AS VARCHAR(100)) + ', '
			SET @I = @I + 1
		END

		RETURN @RESULT
	END

	SELECT DBO.FN_NUM(10)



					--Part –> B:

--6. Implement scalar function to calculate factorial of given number.

	CREATE OR ALTER FUNCTION FN_FACTORIAL
	(@N INT)
	RETURNS INT
	AS
	BEGIN 
		DECLARE @I INT = 1, @FACT INT = 1

		WHILE @I <= @N
		BEGIN
			SET @FACT = @FACT * @I
			SET @I = @I + 1
		END
		RETURN @FACT
	END

	SELECT DBO.FN_FACTORIAL(5)

--7. Implement scalar function to check palindrome number.

	CREATE OR ALTER FUNCTION FN_PALINDROME
	(@N INT)
	RETURNS VARCHAR(50)
	AS
	BEGIN
		DECLARE @D INT, @REV INT = 0, @ORIGINAL INT = @N;

		WHILE @N != 0
		BEGIN
			SET @D = @N % 10
			SET @REV = @REV * 10 + @D
			SET @N = @N/10
		END

		IF @ORIGINAL = @REV
			RETURN 'IS PALINDROME'
		
		RETURN 'IS NOT PALINDROME' 
	END

	SELECT DBO.FN_PALINDROME(121)

--8. Implement scalar function to find maximum of three numbers.

	CREATE OR ALTER FUNCTION dbo.GetMaxOfThree
	(
		@Num1 INT,
		@Num2 INT,
		@Num3 INT
	)
	RETURNS INT
	AS
	BEGIN
		DECLARE @MaxVal INT;

		SELECT @MaxVal = MAX(V) 
		FROM (VALUES (@Num1), (@Num2), (@Num3)) AS T(V);

		RETURN @MaxVal;
	END;

	SELECT dbo.GetMaxOfThree(15, 42, 28) AS MaximumNumber;

--9. Implement scalar function to calculate square and cube of a number.

		-- 1. Scalar Function for Square
		CREATE OR ALTER FUNCTION dbo.CalculateSquare
		(
			@Num INT
		)
		RETURNS INT
		AS
		BEGIN
			RETURN @Num * @Num;
		END;

		-- 2. Scalar Function for Cube
		CREATE OR ALTER FUNCTION dbo.CalculateCube
		(
			@Num INT
		)
		RETURNS INT
		AS
		BEGIN
			RETURN @Num * @Num * @Num;
		END;

		SELECT 
			dbo.CalculateSquare(4) AS SquareValue, 
			dbo.CalculateCube(4) AS CubeValue;


SELECT * FROM EMPLOYEE

--From the table EMPLOYEE perform the following queries:

						--Part –> C:

--10. Implement scalar function to return employee full details using EID.

	CREATE FUNCTION dbo.GetEmployeeDetails
	(
		@EID INT
	)
	RETURNS TABLE
	AS
	RETURN
	(
		SELECT EID, FIRSTNAME, LASTNAME, DEPARTMENT, SALARY, CITY, GENDER, JOININGYEAR
		FROM EMPLOYEE
		WHERE EID = @EID
	);

	SELECT * FROM dbo.GetEmployeeDetails(101);

--11. Implement scalar function to return highest salary from a given department.

	CREATE FUNCTION dbo.GetHighestSalaryByDept
	(
		@Department VARCHAR(50)
	)
	RETURNS DECIMAL(10,2)
	AS
	BEGIN
		DECLARE @MaxSalary DECIMAL(10,2);

		SELECT @MaxSalary = MAX(SALARY)
		FROM EMPLOYEE
		WHERE DEPARTMENT = @Department;

		RETURN ISNULL(@MaxSalary, 0);
	END;

	SELECT dbo.GetHighestSalaryByDept('IT') AS HighestITSalary;

--12. Implement scalar function to count total employees in EMPLOYEE table.

	CREATE FUNCTION dbo.GetTotalEmployeesCount()
	RETURNS INT
	AS
	BEGIN
		DECLARE @Total INT;

		SELECT @Total = COUNT(*) 
		FROM EMPLOYEE;

		RETURN @Total;
	END;

		SELECT dbo.GetTotalEmployeesCount() AS TotalEmployees;

--13. Implement scalar function to find total experience of employee using JoiningYear.

	CREATE FUNCTION dbo.GetEmployeeExperience
	(
		@EID INT
	)
	RETURNS INT
	AS
	BEGIN
		DECLARE @JoiningYear INT;
		DECLARE @Experience INT;

		SELECT @JoiningYear = JOININGYEAR
		FROM EMPLOYEE
		WHERE EID = @EID;

		IF @JoiningYear IS NULL
			RETURN NULL;

		-- Calculates experience based on the current year (2026)
		SET @Experience = YEAR(GETDATE()) - @JoiningYear;

		RETURN @Experience;
	END;

	SELECT dbo.GetEmployeeExperience(101) AS ExperienceYears;

--14. Implement scalar function to return total number of employees in a given department.

	CREATE FUNCTION dbo.GetEmployeeCountByDepartment
	(
		@Department VARCHAR(50)
	)
	RETURNS INT
	AS
	BEGIN
		DECLARE @Count INT;

		SELECT @Count = COUNT(*)
		FROM EMPLOYEE
		WHERE DEPARTMENT = @Department;

		RETURN @Count;
	END;

	SELECT dbo.GetEmployeeCountByDepartment('HR') AS HREmployeeCount;

--15. Implement scalar function to count total employees from a given city.

	CREATE FUNCTION dbo.GetEmployeeCountByCity
	(
		@City VARCHAR(50)
	)
	RETURNS INT
	AS
	BEGIN
		DECLARE @Count INT;

		SELECT @Count = COUNT(*)
		FROM EMPLOYEE
		WHERE CITY = @City;

		RETURN @Count;
	END;

	SELECT dbo.GetEmployeeCountByCity('New York') AS CityEmployeeCount;
