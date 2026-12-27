
                        -- PART -> A:

-- 1. Handle Divide by Zero Error and Print message like: Error occurs that is - Divide by zero error.
BEGIN TRY
    SELECT 1 / 0 AS ANS;
END TRY
BEGIN CATCH
    PRINT 'Error occurs that is - ' + ERROR_MESSAGE();
END CATCH;
GO

-- 2. Try to convert string to integer and handle the error using try…catch block.
BEGIN TRY
    SELECT CAST('ABC' AS INT) AS NUM_VALUE;
END TRY
BEGIN CATCH
    SELECT
        ERROR_NUMBER() AS ERROR_NUM,
        ERROR_MESSAGE() AS ERROR_MSG;
END CATCH;
GO

-- 3. Create a procedure that prints the sum of two numbers: take both numbers as integer & handle
--    exception with all error functions if any one enters string value in numbers otherwise print result.
CREATE OR ALTER PROC SUM_OF_NUM
    @N1 VARCHAR(30),
    @N2 VARCHAR(30)
AS
BEGIN
    BEGIN TRY
        DECLARE @NUM1 INT = CAST(@N1 AS INT);
        DECLARE @NUM2 INT = CAST(@N2 AS INT);
        DECLARE @SUM INT = @NUM1 + @NUM2;
        PRINT 'SUM: ' + CAST(@SUM AS VARCHAR(30));
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERROR_NUM,
            ERROR_SEVERITY() AS ERROR_SEVERITY,
            ERROR_STATE() AS ERROR_STATE,
            ERROR_PROCEDURE() AS ERROR_PROCEDURE,
            ERROR_LINE() AS ERROR_LINE,
            ERROR_MESSAGE() AS ERROR_MSG;
    END CATCH
END;
GO

EXEC SUM_OF_NUM '15', '15';
EXEC SUM_OF_NUM '15', 'FIFTY';
GO

-- 4. Handle a Primary Key Violation while inserting data into STUDENT_INFO table and print the error
--    details such as the error message, error number, severity, and state.
BEGIN TRY
    INSERT INTO STUDENT_INFO (RON, NAME, BRANCH)
    VALUES (101, 'RIYA', 'IT CES');
END TRY
BEGIN CATCH
    SELECT
        ERROR_MESSAGE() AS MSG,
        ERROR_NUMBER() AS NUM,
        ERROR_SEVERITY() AS SEVERITY,
        ERROR_STATE() AS STATE;
END CATCH;
GO

-- 5. Throw custom exception using stored procedure which accepts RNO as input & that throws Error like
--    no RNO is available in database.
CREATE OR ALTER PROC PR_RNO
    @ROLL INT
AS
BEGIN
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM STUDENT_INFO WHERE RON = @ROLL)
        BEGIN
            THROW 50001, 'NO RNO IS AVAILABLE IN DATABASE', 1;
        END
        ELSE
        BEGIN
            SELECT * FROM STUDENT_INFO WHERE RON = @ROLL;
        END
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_RNO 111;
GO





                                -- PART -> B:

-- 6. Create a stored procedure to update employee SALARY and throw custom exception if salary is
--    negative or zero (Use EMPLOYEE Table).
CREATE OR ALTER PROC PR_UPDATE_SALARY
    @EID INT,
    @SALARY DECIMAL(18, 2)
AS
BEGIN
    BEGIN TRY
        IF @SALARY <= 0
        BEGIN
            THROW 50002, 'SALARY MUST BE GREATER THAN ZERO', 1;
        END

        UPDATE EMPLOYEE
        SET SALARY = @SALARY
        WHERE EID = @EID;

        PRINT 'SALARY UPDATED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_UPDATE_SALARY 112, -5000;
GO

-- 7. Handle a Foreign Key Violation while inserting data into RESULT table and print appropriate error
--    message (Use RESULT Table).
CREATE OR ALTER PROC PR_INSERT_RESULT
    @RNO INT,
    @MARKS INT
AS
BEGIN
    BEGIN TRY
        INSERT INTO RESULT (RNO, MARKS)
        VALUES (@RNO, @MARKS);

        PRINT 'RESULT INSERTED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() = 547
            PRINT 'FOREIGN KEY VIOLATION: Referenced record does not exist.';
        ELSE
            PRINT 'Error: ' + ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC PR_INSERT_RESULT 999, 85;
GO

-- 8. Handle Invalid Date Format while inserting data into DEPOSIT table.
CREATE OR ALTER PROC PR_INSERT_DEPOSIT
    @ACTNO INT,
    @CNAME VARCHAR(50),
    @ADATE VARCHAR(30),
    @AMOUNT DECIMAL(18, 2)
AS
BEGIN
    BEGIN TRY
        DECLARE @VALID_DATE DATE = CONVERT(DATE, @ADATE, 103);

        INSERT INTO DEPOSIT (ACTNO, CNAME, ADATE, AMOUNT)
        VALUES (@ACTNO, @CNAME, @VALID_DATE, @AMOUNT);

        PRINT 'DEPOSIT RECORD INSERTED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            'INVALID DATE FORMAT: ' + ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_INSERT_DEPOSIT 101, 'MEET', '32/13/2026', 5000;
GO

-- 9. Create a stored procedure that validates gender column and throws error if value is other than male or
--    female (Use EMPLOYEE Table).
CREATE OR ALTER PROC PR_VALIDATE_GENDER
    @EID INT,
    @GENDER VARCHAR(10)
AS
BEGIN
    BEGIN TRY
        IF UPPER(LTRIM(RTRIM(@GENDER))) NOT IN ('MALE', 'FEMALE')
        BEGIN
            THROW 50003, 'INVALID GENDER: Value must be MALE or FEMALE', 1;
        END

        UPDATE EMPLOYEE
        SET GENDER = UPPER(LTRIM(RTRIM(@GENDER)))
        WHERE EID = @EID;

        PRINT 'GENDER UPDATED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_VALIDATE_GENDER 112, 'OTHER';
GO

-- 10. Create a stored procedure that accepts joiningyear and throws custom exception if entered year is
--     greater than current year (Use EMPLOYEE Table).
CREATE OR ALTER PROC PR_CHECK_JOININGYEAR
    @EID INT,
    @JOININGYEAR INT
AS
BEGIN
    BEGIN TRY
        IF @JOININGYEAR > YEAR(GETDATE())
        BEGIN
            THROW 50004, 'JOININGYEAR CANNOT BE GREATER THAN CURRENT YEAR', 1;
        END

        UPDATE EMPLOYEE
        SET JOININGYEAR = @JOININGYEAR
        WHERE EID = @EID;

        PRINT 'JOININGYEAR UPDATED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_CHECK_JOININGYEAR 112, 2030;
GO


                
                
                
                
                
                -- PART -> C: 

-- 10. Create a stored procedure to delete employee record and handle exception if employee does not exist.
CREATE OR ALTER PROC PR_DELETE_EMPLOYEE
    @EID INT
AS
BEGIN
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM EMPLOYEE WHERE EID = @EID)
        BEGIN
            THROW 50005, 'EMPLOYEE RECORD DOES NOT EXIST', 1;
        END

        DELETE FROM EMPLOYEE
        WHERE EID = @EID;

        PRINT 'EMPLOYEE DELETED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_DELETE_EMPLOYEE 9999;
GO

-- 11. Create a stored procedure that throws custom exception if department name is NULL during insertion.
CREATE OR ALTER PROC PR_INSERT_EMPLOYEE_DEPT_CHECK
    @EID INT,
    @FIRSTNAME VARCHAR(50),
    @LASTNAME VARCHAR(50),
    @DEPARTMENT VARCHAR(50),
    @SALARY DECIMAL(18, 2),
    @CITY VARCHAR(50),
    @GENDER VARCHAR(10),
    @JOININGYEAR INT
AS
BEGIN
    BEGIN TRY
        IF @DEPARTMENT IS NULL OR LTRIM(RTRIM(@DEPARTMENT)) = ''
        BEGIN
            THROW 50006, 'DEPARTMENT NAME CANNOT BE NULL OR EMPTY', 1;
        END

        INSERT INTO EMPLOYEE (EID, FIRSTNAME, LASTNAME, DEPARTMENT, SALARY, CITY, GENDER, JOININGYEAR)
        VALUES (@EID, @FIRSTNAME, @LASTNAME, @DEPARTMENT, @SALARY, @CITY, @GENDER, @JOININGYEAR);

        PRINT 'EMPLOYEE INSERTED SUCCESSFULLY';
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ERR_NUM,
            ERROR_MESSAGE() AS MSG;
    END CATCH
END;
GO

EXEC PR_INSERT_EMPLOYEE_DEPT_CHECK 130, 'KAVYA', 'PATEL', NULL, 55000, 'RAJKOT', 'FEMALE', 2026;
GO