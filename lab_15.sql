			
	SELECT * FROM PUBLISHER
	SELECT * FROM AUTHOR
	SELECT * FROM BOOK

			--Part –> A:

--1. List all books with their authors.

	SELECT TITLE,AUTHORNAME
	FROM BOOK B INNER JOIN AUTHOR A
	ON B.AUTHORID = A.AUTHORID

--2. List all books with their publishers.

	SELECT TITLE,PUBLISHERNAME
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID

--3. List all books with their authors and publishers.

	SELECT TITLE,AUTHORNAME,PUBLISHERNAME
	FROM BOOK B INNER JOIN AUTHOR A
	ON B.AUTHORID = A.AUTHORID
	INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID	

--4. List all books published after 2010 with their authors and publisher and price.

	SELECT TITLE,AUTHORNAME,PUBLISHERNAME,PRICE
	FROM BOOK B INNER JOIN AUTHOR A
	ON B.AUTHORID = A.AUTHORID
	INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	WHERE PUBLICATIONYEAR > 2010

--5. List all authors and the number of books they have written.

	SELECT AUTHORNAME,COUNT(TITLE) AS NO_BOOK
	FROM BOOK B INNER JOIN AUTHOR A
	ON B.AUTHORID = A.AUTHORID
	GROUP BY AUTHORNAME

--6. List all publishers and the total price of books they have published.
	
	SELECT PUBLISHERNAME, SUM(PRICE) AS PRICE
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	GROUP BY PUBLISHERNAME

--7. List authors who have not written any books.

	SELECT AUTHORNAME,BOOKID
	FROM AUTHOR A LEFT JOIN BOOK B
	ON A.AUTHORID = B.AUTHORID
	WHERE BOOKID IS NULL

--8. Display the total number of books written by each author along with the average price of their books.

	SELECT AUTHORNAME,
	COUNT(BOOKID) AS COUNT_BOOK, AVG(PRICE) AS AVG_PRICE
	FROM AUTHOR A INNER JOIN BOOK B
	ON A.AUTHORID = B.AUTHORID
	GROUP BY AUTHORNAME

--9. lists each publisher along with the total number of books they have published, sorted from highest to
--lowest.

	SELECT PUBLISHERNAME,COUNT(BOOKID) AS COUNT_BOOK
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	GROUP BY PUBLISHERNAME
	ORDER BY COUNT(BOOKID) DESC

--10. Display number of books published each year.

	SELECT PUBLICATIONYEAR,COUNT(BOOKID)AS COUNT_BOOK
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	GROUP BY PUBLICATIONYEAR



			--Part –> B:


--11. List the publishers whose total book prices exceed 500, ordered by the total price.

	SELECT PUBLISHERNAME, SUM(PRICE)AS BOOK_PRICE
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	GROUP BY PUBLISHERNAME
	HAVING SUM(PRICE) > 500
	ORDER BY SUM(PRICE)

--12. List most expensive book for each author, sort it with the highest price.

	SELECT AUTHORNAME,MAX(PRICE)AS MAX_PRICE
	FROM AUTHOR A LEFT JOIN BOOK B
	ON A.AUTHORID = B.AUTHORID
	GROUP BY AUTHORNAME
	ORDER BY MAX(PRICE) DESC

--13. Display publisher name and difference between maximum and minimum book price.

	SELECT PUBLISHERNAME,
	MAX(PRICE)-MIN(PRICE)AS DIFFERENCE
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	GROUP BY PUBLISHERNAME

--14. List publisher name and total price of books published each year.

	SELECT PUBLICATIONYEAR,PUBLISHERNAME,
	SUM(PRICE)AS TOTAL_PRICE
	FROM BOOK B INNER JOIN PUBLISHER P
	ON B.PUBLISHERID = P.PUBLISHERID
	GROUP BY PUBLICATIONYEAR,PUBLISHERNAME

--15. Display author name and total price of books sorted by highest total price.

	SELECT AUTHORNAME,SUM(PRICE)AS TOTAL_PRICE
	FROM AUTHOR A INNER JOIN BOOK B
	ON A.AUTHORID = B.AUTHORID
	GROUP BY AUTHORNAME
	ORDER BY SUM(PRICE) DESC
	


						--Part –> C:

	CREATE TABLE EMPLOYEE_MASTER
	(
		EMPLOYEENO VARCHAR(30),
		NAME VARCHAR(30),
		MANAGERNO VARCHAR(30)
	);

	INSERT INTO EMPLOYEE_MASTER
	VALUES ('E01', 'Tarun', NULL),
		   ('E02', 'Rohan', 'E02'),
		   ('E03', 'Priya', 'E01'),
		   ('E04', 'Milan', 'E03'),
		   ('E05', 'Jay', 'E01'),
		   ('E06', 'Anjana','E04');

	SELECT * FROM EMPLOYEE_MASTER

--16. Retrieve the names of employee along with their manager’s name from the Employee table.

	SELECT 
		e.NAME AS Employee_Name, 
		m.NAME AS Manager_Name
	FROM EMPLOYEE_MASTER e
	LEFT JOIN EMPLOYEE_MASTER m ON e.MANAGERNO = m.EMPLOYEENO;

--17. Display employees who are managers.

	SELECT DISTINCT m.EMPLOYEENO, M.NAME
	FROM EMPLOYEE_MASTER e
	JOIN EMPLOYEE_MASTER m ON e.MANAGERNO = m.EMPLOYEENO;

--18. Display number of employees working under each manager.

	SELECT MANAGERNO, COUNT(*) AS TotalEmployees
	FROM EMPLOYEE_MASTER
	WHERE MANAGERNO IS NOT NULL
	GROUP BY MANAGERNO;

--19. Display the employee’s name along with their manager’s name and senior manager name.

	SELECT 
    m.NAME AS Manager_Name, 
    COUNT(e.EMPLOYEENO) AS Employee_Count
	FROM EMPLOYEE_MASTER e JOIN EMPLOYEE_MASTER m 
	ON e.MANAGERNO = m.EMPLOYEENO
	GROUP BY m.EMPLOYEENO, m.NAME;

--20. Display managers and count of employees under them in descending order.
	
	SELECT m.NAME AS Manager_Name, 
    COUNT(e.EMPLOYEENO) AS Employee_Count
	FROM EMPLOYEE_MASTER e JOIN EMPLOYEE_MASTER m 
	ON e.MANAGERNO = m.EMPLOYEENO
	GROUP BY m.EMPLOYEENO, m.NAME
	ORDER BY Employee_Count DESC;