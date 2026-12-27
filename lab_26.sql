
-- From the table STUDENT perform the following queries:

            -- PART -> A:

-- 1. Create a table valued function to display all student records.
CREATE FUNCTION fn_GetAllStudents()
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
);
GO
SELECT * FROM dbo.fn_GetAllStudents();
GO

-- 2. Create a table valued function that accepts CITY and returns all students from that city.
CREATE FUNCTION fn_GetStudentsByCity(@CITY VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE CITY = @CITY
);
GO
SELECT * FROM dbo.fn_GetStudentsByCity('Rajkot');
GO

-- 3. Create a table valued function that accepts BRANCH and returns all students of that branch.
CREATE FUNCTION fn_GetStudentsByBranch(@BRANCH VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE BRANCH = @BRANCH
);
GO
SELECT * FROM dbo.fn_GetStudentsByBranch('CE');
GO

-- 4. Create a table valued function that accepts SPI and returns students whose SPI is greater than entered SPI.
CREATE FUNCTION fn_GetStudentsByMinSPI(@SPI DECIMAL(4, 2))
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE SPI > @SPI
);
GO
SELECT * FROM dbo.fn_GetStudentsByMinSPI(8.00);
GO

-- 5. Create a table valued function that accepts MIN_SPI and MAX_SPI and returns students whose SPI lies between given range.
CREATE FUNCTION fn_GetStudentsBySPIRange(
    @MIN_SPI DECIMAL(4, 2),
    @MAX_SPI DECIMAL(4, 2)
)
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE SPI BETWEEN @MIN_SPI AND @MAX_SPI
);
GO
SELECT * FROM dbo.fn_GetStudentsBySPIRange(7.50, 9.00);
GO





                    -- PART –> B:

-- 6. Create a table valued function that accepts STDID and returns details of that student.
CREATE FUNCTION fn_GetStudentById(@STDID INT)
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE STDID = @STDID
);
GO
SELECT * FROM dbo.fn_GetStudentById(101);
GO

-- 7. Create a table valued function that accepts CITY and returns students whose SPI is greater than 7 from that city.
CREATE FUNCTION fn_GetHighSPIStudentsByCity(@CITY VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE CITY = @CITY AND SPI > 7
);
GO
SELECT * FROM dbo.fn_GetHighSPIStudentsByCity('Ahmedabad');
GO

-- 8. Create a table valued function that accepts BRANCH and returns students whose SPI is less than 8 from that branch.
CREATE FUNCTION fn_GetLowSPIStudentsByBranch(@BRANCH VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE BRANCH = @BRANCH AND SPI < 8
);
GO
SELECT * FROM dbo.fn_GetLowSPIStudentsByBranch('IT');
GO

-- 9. Create a table valued function that accepts TOPN and returns top N students based on SPI.
CREATE FUNCTION fn_GetTopNStudents(@TOPN INT)
RETURNS TABLE
AS
RETURN (
    SELECT TOP (@TOPN) WITH TIES STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    ORDER BY SPI DESC
);
GO
SELECT * FROM dbo.fn_GetTopNStudents(5);
GO

-- 10. Create a table valued function that accepts BRANCH and returns highest SPI student from that branch.
CREATE FUNCTION fn_GetTopStudentByBranch(@BRANCH VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT TOP 1 WITH TIES STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE BRANCH = @BRANCH
    ORDER BY SPI DESC
);
GO
SELECT * FROM dbo.fn_GetTopStudentByBranch('CE');
GO




                        -- PART –> C:

-- 11. Create a table valued function that accepts CITY and returns total students from that city.
CREATE FUNCTION fn_CountStudentsByCity(@CITY VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT @CITY AS CITY, COUNT(*) AS TOTAL_STUDENTS
    FROM STUDENT
    WHERE CITY = @CITY
);
GO
SELECT * FROM dbo.fn_CountStudentsByCity('Surat');
GO

-- 12. Create a table valued function that accepts BRANCH and returns students ordered by SPI in descending order.
CREATE FUNCTION fn_GetStudentsByBranchDesc(@BRANCH VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT TOP 100 PERCENT STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE BRANCH = @BRANCH
    ORDER BY SPI DESC
);
GO
SELECT * FROM dbo.fn_GetStudentsByBranchDesc('CE');
GO

-- 13. Create a table valued function that accepts CITY and returns top 3 student from that city based on SPI.
CREATE FUNCTION fn_GetTop3StudentsByCity(@CITY VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT TOP 3 WITH TIES STDID, NAME, CITY, BRANCH, SPI
    FROM STUDENT
    WHERE CITY = @CITY
    ORDER BY SPI DESC
);
GO
SELECT * FROM dbo.fn_GetTop3StudentsByCity('Rajkot');
GO

-- 14. Create a table valued function that accepts STDID and returns student rank based on SPI (RANK).
CREATE FUNCTION fn_GetStudentRank(@STDID INT)
RETURNS TABLE
AS
RETURN (
    WITH RankedStudents AS (
        SELECT
            STDID,
            NAME,
            BRANCH,
            SPI,
            RANK() OVER (ORDER BY SPI DESC) AS SPI_RANK
        FROM STUDENT
    )
    SELECT STDID, NAME, BRANCH, SPI, SPI_RANK
    FROM RankedStudents
    WHERE STDID = @STDID
);
GO
SELECT * FROM dbo.fn_GetStudentRank(101);
GO

-- 15. Create a table valued function that accepts BRANCH and returns students having second highest SPI from that branch.
CREATE FUNCTION fn_GetSecondHighestSPIByBranch(@BRANCH VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    WITH BranchRanks AS (
        SELECT
            STDID,
            NAME,
            CITY,
            BRANCH,
            SPI,
            DENSE_RANK() OVER (ORDER BY SPI DESC) AS SPI_RANK
        FROM STUDENT
        WHERE BRANCH = @BRANCH
    )
    SELECT STDID, NAME, CITY, BRANCH, SPI
    FROM BranchRanks
    WHERE SPI_RANK = 2
);
GO
SELECT * FROM dbo.fn_GetSecondHighestSPIByBranch('CE');
GO