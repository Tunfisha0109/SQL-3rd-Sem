					
						--Part –> A:

--1. Create a cursor Employee_Cursor to fetch all rows from EMPLOYEE table and display them.

	DECLARE @EID INT, 
			@NAME VARCHAR(30),
			@DEP VARCHAR(30), 
			@SALARY DECIMAL(8,2),
			@CITY VARCHAR(30), 
			@GEN VARCHAR(30),
			@YEAR INT;
	DECLARE EMLOYEE_CURSOR CURSOR
	FOR 
		SELECT EID,FIRSTNAME,DEPARTMENT,SALARY,
			   CITY,GENDER,JOININGYEAR 
			   FROM EMPLOYEE

	OPEN EMLOYEE_CURSOR
	FETCH NEXT FROM EMLOYEE_CURSOR
	INTO @EID,@NAME,@DEP,@SALARY,@CITY,@GEN,@YEAR;

	WHILE @@FETCH_STATUS = 0
		BEGIN
			PRINT CAST(@EID AS VARCHAR(30)) + '-' + @NAME + '-' + @DEP + '-' + 
			CAST(@SALARY AS VARCHAR(30))+'-' + @CITY + '-' + @GEN + '-' + CAST(@YEAR AS VARCHAR(30))

			FETCH NEXT FROM EMLOYEE_CURSOR 
			INTO @EID,@NAME,@DEP,@SALARY,@CITY,@GEN,@YEAR;
		END

	CLOSE EMLOYEE_CURSOR
	DEALLOCATE EMLOYEE_CURSOR

--2. Create a cursor to display all female employees from EMPLOYEE table.

	DECLARE @ID INT,
			@FNAME VARCHAR(30),
			@GENDER VARCHAR(30)
	DECLARE FEMALE_EMP CURSOR
	FOR 
		SELECT EID,FIRSTNAME,GENDER 
		FROM EMPLOYEE
	
	OPEN FEMALE_EMP
	FETCH NEXT FROM FEMALE_EMP
	INTO @ID,@FNAME,@GENDER

	WHILE @@FETCH_STATUS = 0
		BEGIN
			IF @GENDER = 'FEMALE'
				PRINT CAST(@ID AS VARCHAR(30)) + ' - ' + @FNAME + ' - ' + @GENDER

				FETCH NEXT FROM FEMALE_EMP
				INTO @ID,@FNAME,@GENDER
		END
	CLOSE FEMALE_EMP
	DEALLOCATE FEMALE_EMP

--3. Create a cursor Employee_Cursor_Fetch to fetch records in form of EID_FirstName_LastName.
--(Example: 101_Hetvi_Patel)

	DECLARE @ID INT,
			@FNAME VARCHAR(30),
			@LNAME VARCHAR(30)
	DECLARE EMPLOYEE_CURSOR_FETCH CURSOR
	FOR 
		SELECT EID,FIRSTNAME,LASTNAME
		FROM EMPLOYEE
	
	OPEN EMPLOYEE_CURSOR_FETCH
	FETCH NEXT FROM EMPLOYEE_CURSOR_FETCH
	INTO @ID,@FNAME,@LNAME

	WHILE @@FETCH_STATUS = 0
		BEGIN
				PRINT CAST(@ID AS VARCHAR(30)) + '_' + @FNAME + '_' + @LNAME

				FETCH NEXT FROM EMPLOYEE_CURSOR_FETCH
				INTO @ID,@FNAME,@LNAME
		END
	CLOSE EMPLOYEE_CURSOR_FETCH
	DEALLOCATE EMPLOYEE_CURSOR_FETCH

--4. Create a cursor to find and display all employees with Salary greater than 12000.

	DECLARE @EID INT,
			@FNAME VARCHAR(30),
			@LNAME VARCHAR(30),
			@SALARY DECIMAL(8,2)
	DECLARE EMPLOYEE_SALARY CURSOR
	FOR 
		SELECT EID,FIRSTNAME,LASTNAME,SALARY
		FROM EMPLOYEE
	
	OPEN EMPLOYEE_SALARY
	FETCH NEXT FROM EMPLOYEE_SALARY
	INTO @EID,@FNAME,@LNAME,@SALARY

	WHILE @@FETCH_STATUS = 0
		BEGIN
				IF @SALARY > 12000
				PRINT CAST(@EID AS VARCHAR(30)) + ' - ' + @FNAME + ' - ' + @LNAME +
				' - '+ CAST(@SALARY AS VARCHAR(30))

				FETCH NEXT FROM EMPLOYEE_SALARY
				INTO @EID,@FNAME,@LNAME,@SALARY
		END
	CLOSE EMPLOYEE_SALARY
	DEALLOCATE EMPLOYEE_SALARY

--5. Create a cursor to display all employees who joined in year 2022 or later.

	DECLARE @EID INT,
			@FNAME VARCHAR(30),
			@LNAME VARCHAR(30),
			@YEAR INT
	DECLARE EMPLOYEE_YEAR CURSOR
	FOR 
		SELECT EID,FIRSTNAME,LASTNAME,JOININGYEAR
		FROM EMPLOYEE
	
	OPEN EMPLOYEE_YEAR
	FETCH NEXT FROM EMPLOYEE_YEAR
	INTO @EID,@FNAME,@LNAME,@YEAR

	WHILE @@FETCH_STATUS = 0
		BEGIN
				IF @YEAR >= 2022
				PRINT CAST(@EID AS VARCHAR(30)) + ' - ' + @FNAME + ' - ' + @LNAME +
				' - '+ CAST(@YEAR AS VARCHAR(30))

				FETCH NEXT FROM EMPLOYEE_YEAR
				INTO @EID,@FNAME,@LNAME,@YEAR
		END
	CLOSE EMPLOYEE_YEAR
	DEALLOCATE EMPLOYEE_YEAR

--6. Create a cursor to fetch Employee Name with Department Name.
--(Example: Raj Mehta works in IT Department)

	DECLARE @FNAME VARCHAR(30),
			@LNAME VARCHAR(30),
			@DEP VARCHAR(30)
	DECLARE EMPLOYEE_DEP CURSOR
	FOR 
		SELECT FIRSTNAME,LASTNAME,DEPARTMENT
		FROM EMPLOYEE
	
	OPEN EMPLOYEE_DEP
	FETCH NEXT FROM EMPLOYEE_DEP
	INTO @FNAME,@LNAME,@DEP

	WHILE @@FETCH_STATUS = 0
		BEGIN
				PRINT @FNAME + ' ' + @LNAME + ' WORK IN ' + @DEP + ' DEPARTMENT '

				FETCH NEXT FROM EMPLOYEE_DEP
				INTO @FNAME,@LNAME,@DEP
		END
	CLOSE EMPLOYEE_DEP
	DEALLOCATE EMPLOYEE_DEP

--7. Create a cursor to update CITY as ‘AHMEDABAD’ for employees whose CITY value is NULL.

	DECLARE @CITY VARCHAR(30)
	DECLARE EMPLOYEE_CITY CURSOR
	FOR 
		SELECT CITY
		FROM EMPLOYEE
	
	OPEN EMPLOYEE_CITY
	FETCH NEXT FROM EMPLOYEE_CITY
	INTO @CITY

	WHILE @@FETCH_STATUS = 0
		BEGIN
				UPDATE EMPLOYEE
				SET @CITY = 'AHMEDABAD'
				WHERE CITY IS NULL

				FETCH NEXT FROM EMPLOYEE_CITY
				INTO @CITY
		END
	CLOSE EMPLOYEE_CITY
	DEALLOCATE EMPLOYEE_CITY

--8. Create a cursor to display Employee Name with City Name.
--(Example: Deep Patel lives in Rajkot)

	DECLARE @FNAME VARCHAR(30),
			@LNAME VARCHAR(30),
			@CITY VARCHAR(30)
	DECLARE EMP_CITY CURSOR
	FOR 
		SELECT FIRSTNAME,LASTNAME,CITY
		FROM EMPLOYEE
	
	OPEN EMP_CITY
	FETCH NEXT FROM EMP_CITY
	INTO @FNAME,@LNAME,@CITY

	WHILE @@FETCH_STATUS = 0
		BEGIN
				PRINT @FNAME + ' ' + @LNAME + ' LIVES IN ' + @CITY

				FETCH NEXT FROM EMP_CITY
				INTO @FNAME,@LNAME,@CITY
		END
	CLOSE EMP_CITY
	DEALLOCATE EMP_CITY

--9. Create a cursor to delete employees whose Salary is less than 5000.

	DECLARE @SALARY DECIMAL(8,2)
	DECLARE EMPLOYEE_DELETE CURSOR
	FOR 
		SELECT SALARY
		FROM EMPLOYEE
	
	OPEN EMPLOYEE_DELETE
	FETCH NEXT FROM EMPLOYEE_DELETE
	INTO @SALARY

	WHILE @@FETCH_STATUS = 0
		BEGIN
				DELETE FROM EMPLOYEE
				WHERE @SALARY < 5000

				FETCH NEXT FROM EMPLOYEE_DELETE
				INTO @SALARY
		END
	CLOSE EMPLOYEE_DELETE
	DEALLOCATE EMPLOYEE_DELETE

--10. Create a cursor to display employees department-wise.


		DECLARE @EID INT, @FirstName VARCHAR(50), @LastName VARCHAR(50), @Dept VARCHAR(50);

		DECLARE emp_cursor CURSOR FOR
		SELECT EID, FIRSTNAME, LASTNAME, DEPARTMENT 
		FROM EMPLOYEE 
		ORDER BY DEPARTMENT;

		OPEN emp_cursor;
		FETCH NEXT FROM emp_cursor INTO @EID, @FirstName, @LastName, @Dept;

		WHILE @@FETCH_STATUS = 0
		BEGIN
			PRINT 'ID: ' + CAST(@EID AS VARCHAR) + ' | Name: ' + @FirstName + ' ' + @LastName + ' | Department: ' + @Dept;
			FETCH NEXT FROM emp_cursor INTO @EID, @FirstName, @LastName, @Dept;
		END

		CLOSE emp_cursor;
		DEALLOCATE emp_cursor;


							--Part –> B:

--11. Create a cursor to count total employees from each department.

	DECLARE @Dept VARCHAR(50), @EmpCount INT;

	DECLARE dept_count_cursor CURSOR FOR
	SELECT DEPARTMENT, COUNT(*) 
	FROM EMPLOYEE 
	GROUP BY DEPARTMENT;

	OPEN dept_count_cursor;
	FETCH NEXT FROM dept_count_cursor INTO @Dept, @EmpCount;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'Department: ' + @Dept + ' | Total Employees: ' + CAST(@EmpCount AS VARCHAR);
		FETCH NEXT FROM dept_count_cursor INTO @Dept, @EmpCount;
	END

	CLOSE dept_count_cursor;
	DEALLOCATE dept_count_cursor;

--12. Create a cursor to display employees whose CITY starts with letter ‘R’.

	DECLARE @EID INT, @FirstName VARCHAR(50), @LastName VARCHAR(50), @City VARCHAR(50);

	DECLARE city_r_cursor CURSOR FOR
	SELECT EID, FIRSTNAME, LASTNAME, CITY 
	FROM EMPLOYEE 
	WHERE CITY LIKE 'R%';

	OPEN city_r_cursor;
	FETCH NEXT FROM city_r_cursor INTO @EID, @FirstName, @LastName, @City;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'ID: ' + CAST(@EID AS VARCHAR) + ' | Name: ' + @FirstName + ' ' + @LastName + ' | City: ' + @City;
		FETCH NEXT FROM city_r_cursor INTO @EID, @FirstName, @LastName, @City;
	END

	CLOSE city_r_cursor;
	DEALLOCATE city_r_cursor;

--13. Create a cursor to display top 3 highest salary employees from EMPLOYEE table.

	DECLARE @EID INT, @FirstName VARCHAR(50), @LastName VARCHAR(50), @Salary DECIMAL(10,2);

	DECLARE top3_salary_cursor CURSOR FOR
	SELECT TOP 3 EID, FIRSTNAME, LASTNAME, SALARY 
	FROM EMPLOYEE 
	ORDER BY SALARY DESC;

	OPEN top3_salary_cursor;
	FETCH NEXT FROM top3_salary_cursor INTO @EID, @FirstName, @LastName, @Salary;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'ID: ' + CAST(@EID AS VARCHAR) + ' | Name: ' + @FirstName + ' ' + @LastName + ' | Salary: ' + CAST(@Salary AS VARCHAR);
		FETCH NEXT FROM top3_salary_cursor INTO @EID, @FirstName, @LastName, @Salary;
	END

	CLOSE top3_salary_cursor;
	DEALLOCATE top3_salary_cursor;

--14. Create a cursor to calculate total salary department-wise.
--(Example: IT Department total salary = 33000)

	DECLARE @Dept VARCHAR(50), @TotalSalary DECIMAL(10,2);

	DECLARE dept_salary_cursor CURSOR FOR
	SELECT DEPARTMENT, SUM(SALARY) 
	FROM EMPLOYEE 
	GROUP BY DEPARTMENT;

	OPEN dept_salary_cursor;
	FETCH NEXT FROM dept_salary_cursor INTO @Dept, @TotalSalary;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT @Dept + ' Department total salary = ' + CAST(@TotalSalary AS VARCHAR);
		FETCH NEXT FROM dept_salary_cursor INTO @Dept, @TotalSalary;
	END

	CLOSE dept_salary_cursor;
	DEALLOCATE dept_salary_cursor;

--15. Create a cursor to calculate average salary city-wise.

	DECLARE @City VARCHAR(50), @AvgSalary DECIMAL(10,2);

	DECLARE city_avg_cursor CURSOR FOR
	SELECT CITY, AVG(SALARY) 
	FROM EMPLOYEE 
	GROUP BY CITY;

	OPEN city_avg_cursor;
	FETCH NEXT FROM city_avg_cursor INTO @City, @AvgSalary;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'City: ' + @City + ' | Average Salary = ' + CAST(@AvgSalary AS VARCHAR);
		FETCH NEXT FROM city_avg_cursor INTO @City, @AvgSalary;
	END

	CLOSE city_avg_cursor;
	DEALLOCATE city_avg_cursor;




							--Part –> C:

--16. Create a cursor to display employee experience using JOININGYEAR.
--(Example: Raj Mehta has experience = 4 years)

	DECLARE @FirstName VARCHAR(50), @LastName VARCHAR(50), @JoiningYear INT, @Experience INT;

	DECLARE exp_cursor CURSOR FOR
	SELECT FIRSTNAME, LASTNAME, JOININGYEAR 
	FROM EMPLOYEE;

	OPEN exp_cursor;
	FETCH NEXT FROM exp_cursor INTO @FirstName, @LastName, @JoiningYear;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		SET @Experience = 2026 - @JoiningYear;
		PRINT @FirstName + ' ' + @LastName + ' has experience = ' + CAST(@Experience AS VARCHAR) + ' years';
		FETCH NEXT FROM exp_cursor INTO @FirstName, @LastName, @JoiningYear;
	END

	CLOSE exp_cursor;
	DEALLOCATE exp_cursor;

--17. Create a cursor to display employee full name with annual salary.
--(Example: Hetvi Patel annual salary = 144000)

	DECLARE @FirstName VARCHAR(50), @LastName VARCHAR(50), @Salary DECIMAL(10,2), @AnnualSalary DECIMAL(10,2);

	DECLARE annual_sal_cursor CURSOR FOR
	SELECT FIRSTNAME, LASTNAME, SALARY 
	FROM EMPLOYEE;

	OPEN annual_sal_cursor;
	FETCH NEXT FROM annual_sal_cursor INTO @FirstName, @LastName, @Salary;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		SET @AnnualSalary = @Salary * 12;
		PRINT @FirstName + ' ' + @LastName + ' annual salary = ' + CAST(@AnnualSalary AS VARCHAR);
		FETCH NEXT FROM annual_sal_cursor INTO @FirstName, @LastName, @Salary;
	END

	CLOSE annual_sal_cursor;
	DEALLOCATE annual_sal_cursor;

--18. Create a cursor to calculate total male and female employees separately.

	DECLARE @Gender VARCHAR(10), @Count INT;

	DECLARE gender_cursor CURSOR FOR
	SELECT GENDER, COUNT(*) 
	FROM EMPLOYEE 
	GROUP BY GENDER;

	OPEN gender_cursor;
	FETCH NEXT FROM gender_cursor INTO @Gender, @Count;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'Gender: ' + @Gender + ' | Total Employees = ' + CAST(@Count AS VARCHAR);
		FETCH NEXT FROM gender_cursor INTO @Gender, @Count;
	END

	CLOSE gender_cursor;
	DEALLOCATE gender_cursor;

--19. Create a cursor to display employees whose salary is greater than department average salary.

	DECLARE @EID INT, @FirstName VARCHAR(50), @LastName VARCHAR(50), @Salary DECIMAL(10,2), @Dept VARCHAR(50);

	DECLARE high_than_avg_cursor CURSOR FOR
	SELECT e.EID, e.FIRSTNAME, e.LASTNAME, e.SALARY, e.DEPARTMENT 
	FROM EMPLOYEE e
	WHERE e.SALARY > (
		SELECT AVG(sub.SALARY) 
		FROM EMPLOYEE sub 
		WHERE sub.DEPARTMENT = e.DEPARTMENT
	);

	OPEN high_than_avg_cursor;
	FETCH NEXT FROM high_than_avg_cursor INTO @EID, @FirstName, @LastName, @Salary, @Dept;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'ID: ' + CAST(@EID AS VARCHAR) + ' | Name: ' + @FirstName + ' ' + @LastName + ' | Dept: ' + @Dept + ' | Salary: ' + CAST(@Salary AS VARCHAR);
		FETCH NEXT FROM high_than_avg_cursor INTO @EID, @FirstName, @LastName, @Salary, @Dept;
	END

	CLOSE high_than_avg_cursor;
	DEALLOCATE high_than_avg_cursor;

--20. Create a cursor to transfer all employees from ADMIN department to HR department.

	DECLARE @EID INT, @FirstName VARCHAR(50), @LastName VARCHAR(50);

	DECLARE transfer_cursor CURSOR FOR
	SELECT EID, FIRSTNAME, LASTNAME 
	FROM EMPLOYEE 
	WHERE DEPARTMENT = 'ADMIN';

	OPEN transfer_cursor;
	FETCH NEXT FROM transfer_cursor INTO @EID, @FirstName, @LastName;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		-- Update query to transfer employee to HR
		UPDATE EMPLOYEE 
		SET DEPARTMENT = 'HR' 
		WHERE EID = @EID;

		PRINT 'Transferred employee: ' + @FirstName + ' ' + @LastName + ' (ID: ' + CAST(@EID AS VARCHAR) + ') from ADMIN to HR.';
    
		FETCH NEXT FROM transfer_cursor INTO @EID, @FirstName, @LastName;
	END

	CLOSE transfer_cursor;
	DEALLOCATE transfer_cursor;