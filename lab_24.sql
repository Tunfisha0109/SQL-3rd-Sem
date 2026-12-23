--From the table EMPLOYEE perform the following queries

--Part –> A

SELECT * FROM EMPLOYEE

--1. Create a stored procedure to generate department-wise salary statistics like total salary, average
--salary, minimum salary, and maximum salary. (User enter only department name)

CREATE OR ALTER PROC PR_DEPTWISE_SALARY
@DEPT VARCHAR(30)
AS
BEGIN
		SELECT SUM(SALARY) AS TOTAL_SALARY, 
		AVG(SALARY) AS AVG_SALARY, 
		MIN(SALARY) AS MIN_SALARY, 
		MAX(SALARY) AS MAX_SALARY
		FROM EMPLOYEE
		WHERE @DEPT = DEPARTMENT
END

EXEC PR_DEPTWISE_SALARY 'IT'

--2. Create a stored procedure that accepts a joining year and displays employees who joined that year.

CREATE OR ALTER PROC PR_JOINING_YEAR
@YEAR INT 
AS
BEGIN
		SELECT *
		FROM EMPLOYEE
		WHERE @YEAR = JOININGYEAR
END

EXEC PR_JOINING_YEAR 2026

--3. Create a stored procedure for dynamic employee search using parameters (User may enter partial city name).

CREATE OR ALTER PROC PR_EMP_SEARCH
@CITY VARCHAR(30)
AS
BEGIN
		SELECT *
		FROM EMPLOYEE
		WHERE CITY LIKE '%' + @CITY + '%'
END

EXEC PR_EMP_SEARCH 'B'

--4. Create a stored procedure that accepts a salary amount and displays employees earning more than the
--entered salary.

CREATE OR ALTER PROC PR_SALARY_EMP
@SALARY INT 
AS
BEGIN
		SELECT * 
		FROM EMPLOYEE 
		WHERE @SALARY < SALARY
END

EXEC PR_SALARY_EMP 12000

--5. Create a stored procedure to display top N highest paid employees from each department (Value of N
--is entered by user).

CREATE OR ALTER PROC PR_TOP_N
@N INT 
AS
BEGIN
		SELECT *
		FROM (SELECT *,
				DENSE_RANK() OVER(PARTITION BY DEPARTMENT
									ORDER BY SALARY DESC) AS DENSE_RK
			FROM EMPLOYEE) AS RK
		WHERE DENSE_RK <= @N
END

EXEC PR_TOP_N 2

--6. Create a stored procedure to increase salary department-wise by a given percentage. (User Enter
--Department Name and %, e.g. Computer 10).

CREATE OR ALTER PROC PR_DEPT_PERCENT
@DEPT VARCHAR(30), @PERCENT DECIMAL(5,2)
AS
BEGIN
		UPDATE EMPLOYEE 
		SET SALARY = SALARY + (SALARY * @PERCENT / 100.000)
		WHERE @DEPT = DEPARTMENT

		SELECT *
		FROM EMPLOYEE
		WHERE @DEPT = DEPARTMENT
END

EXEC PR_DEPT_PERCENT 'ADMIN',20

--7. Create a stored procedure to display employees having experience greater than or equal to the entered years.

CREATE OR ALTER PROC PR_EXPERIENCE
@YEAR INT
AS
BEGIN
		SELECT *
		FROM EMPLOYEE
		WHERE YEAR(GETDATE()) - JOININGYEAR >= @YEAR
END

EXEC PR_EXPERIENCE 6

--8. Create a stored procedure that accepts a number as input and displays details of the last N employees
--who joined the organization.

CREATE OR ALTER PROC PR_LAST_N_EMP
@N INT
AS
BEGIN
		SELECT *
		FROM (SELECT *,
			  DENSE_RANK() OVER(ORDER BY EID DESC) AS DENSE_RK
			  FROM EMPLOYEE) AS RK
		WHERE DENSE_RK <= @N
END

EXEC PR_LAST_N_EMP 4





--From the table AUTHOR, PUBLISHER and BOOK perform the following queries

--Part –> B

SELECT * FROM AUTHOR
SELECT * FROM PUBLISHER
SELECT * FROM BOOK

--9. Create a stored procedure that accepts an author name and displays all books written by that author.

CREATE OR ALTER PROC PR_AUTHOR_BOOK
@NAME VARCHAR(30)
AS
BEGIN
		SELECT AUTHORNAME, TITLE
		FROM AUTHOR A
		INNER JOIN 
		BOOK B
		ON A.AUTHORID = B.AUTHORID
		WHERE AUTHORNAME = @NAME
END

EXEC PR_AUTHOR_BOOK 'CHETAN BHAGAT'

--10. Create a stored procedure that accepts a publication year and displays books published after that year.

CREATE OR ALTER PROC PR_PUBLIC_YEAR
@YEAR INT
AS
BEGIN
		SELECT TITLE,PUBLICATIONYEAR 
		FROM BOOK
		WHERE @YEAR < PUBLICATIONYEAR
END

EXEC PR_PUBLIC_YEAR 2004

--11. Create a stored procedure that accepts a country name and displays all authors from that country with
--their books.

CREATE PROCEDURE GetAuthorsAndBooksByCountry
    @CountryName VARCHAR(100)
AS
BEGIN
    SELECT 
        a.AUTHORID,
        a.AUTHORID,
        a.COUNTRY,
        b.BOOKID,
        b.TITLE AS BookTitle
    FROM AUTHOR a
    LEFT JOIN BOOK b 
	ON a.AUTHORID = b.AUTHORID
    WHERE a.COUNTRY = @CountryName;
END

EXEC GetAuthorsAndBooksByCountry 'INDIA'

--12. Create a stored procedure that accepts a number as input and displays the top N most expensive books
--with author and publisher details.

CREATE PROCEDURE GetTopExpensiveBooks
    @TopN INT
AS
BEGIN
    SELECT TOP (@TopN)
        b.BOOKID,
        b.TITLE AS BookTitle,
        b.PRICE,
        a.AUTHORNAME,
        p.PUBLISHERNAME
    FROM BOOK b
    INNER JOIN AUTHOR a 
	ON b.AUTHORID = a.AUTHORID
    INNER JOIN PUBLISHER p 
	ON b.PUBLISHERID = p.PUBLISHERID
    ORDER BY b.PRICE DESC;
END

EXEC GetTopExpensiveBooks 2






--Part –> C

--13. Create a stored procedure that accepts a publisher name and displays the total number of books
--published by that publisher.

CREATE PROCEDURE GetTotalBooksByPublisher
    @PublisherName VARCHAR(100)
AS
BEGIN
    SELECT 
        p.PUBLISHERNAME,
        COUNT(b.BOOKID) AS TotalBooks
    FROM PUBLISHER p
    LEFT JOIN BOOK b 
	ON p.PUBLISHERID = b.PUBLISHERID
    WHERE p.PUBLISHERNAME = PUBLISHERNAME
    GROUP BY p.PUBLISHERNAME;
END

EXEC GetTotalBooksByPublisher 'PENGUIN INDIA'

--14. Create a stored procedure that accepts a price range (Min Price Max Price) and displays books whose
--prices fall within that range.

CREATE PROCEDURE GetBooksByPriceRange
    @MinPrice DECIMAL(10,2),
    @MaxPrice DECIMAL(10,2)
AS
BEGIN
    SELECT 
        BOOKID,
        TITLE,
        PRICE
    FROM BOOK
    WHERE PRICE BETWEEN @MinPrice AND @MaxPrice
    ORDER BY PRICE ASC;
END

EXEC GetBooksByPriceRange @MinPrice = 250.00, @MaxPrice = 350.00

--15. Create a stored procedure that accepts an author ID and deletes all books written by that author.

CREATE PROCEDURE DeleteBooksByAuthorID
    @AuthorID INT
AS
BEGIN
    DELETE FROM BOOK
    WHERE AUTHORID = @AuthorID;
END

EXEC DeleteBooksByAuthorID @AuthorID = 5