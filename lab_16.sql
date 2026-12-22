
	SELECT * FROM STADIUM 
	SELECT * FROM TEAM 
	SELECT * FROM PLAYER					

					--Part –> A:

--1. Display players who belong to teams located in ‘Mumbai’.

	SELECT PLAYER_FIRST_NAME AS NAME  
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID
	WHERE TEAM_NAME='MUMBAI INDIANS'

--2. Display all teams and players.

	SELECT *  
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID	

--3. Display players along with team wins and stadium city.

	SELECT PLAYER_FIRST_NAME TEAM_WINS,Stadium_city 
	FROM STADIUM S INNER JOIN TEAM T
	ON S.Stadium_id = T.HOME_STADIUM_ID
	JOIN PLAYER P
	ON P.TEAM_ID = T. TEAM_ID

--4. Display team name and number of players in each team.

	SELECT TEAM_NAME,COUNT(PLAYER_ROLE) AS NO_BOWLER
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID
	GROUP BY TEAM_NAME

--5. Display team name, coach, and number of bowlers in each team.

	SELECT TEAM_NAME,TEAM_COACH,COUNT(PLAYER_ROLE) AS NO_BOWLER
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID
	WHERE PLAYER_ROLE = 'BOWLER'
	GROUP BY TEAM_NAME,TEAM_COACH

--6. Display team name with count of batsmen, bowlers, and all-rounders.

	SELECT TEAM_NAME, COUNT(PLAYER_ROLE) AS NO_BATSMEN
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID
	WHERE PLAYER_ROLE='BATSMAN'
	GROUP BY TEAM_NAME

	SELECT TEAM_NAME, COUNT(PLAYER_ROLE) AS NO_BOWLER
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID
	WHERE PLAYER_ROLE='BOWLER'
	GROUP BY TEAM_NAME

	SELECT TEAM_NAME, COUNT(PLAYER_ROLE) AS NO_ALLROUNDER
	FROM PLAYER P INNER JOIN TEAM T
	ON P.TEAM_ID = T.TEAM_ID
	WHERE PLAYER_ROLE='ALL-ROUNDER'
	GROUP BY TEAM_NAME

--7. Display stadiums where teams have won more than 10 matches.

	SELECT STADIUM_NAME
	FROM STADIUM S INNER JOIN TEAM T
	ON S.Stadium_id = T.HOME_STADIUM_ID
	WHERE TEAM_WINS > 10 

--8. Display team name and number of players whose matches played is greater than 25.

	SELECT 	TEAM_NAME,COUNT(PLAYER_ID) AS NO_PLAYER 
	FROM TEAM T INNER JOIN PLAYER P
	ON T.TEAM_ID = P.TEAM_ID
	WHERE PLAYER_MATCHES_PLAYED >25
	GROUP BY TEAM_NAME

--9. Display team name and total number of players having jersey number greater than 30.

	SELECT 	TEAM_NAME,COUNT(PLAYER_ID) AS NO_PLAYER 
	FROM TEAM T INNER JOIN PLAYER P
	ON T.TEAM_ID = P.TEAM_ID
	WHERE PLAYER_JERSEY_NUMBER > 30 
	GROUP BY TEAM_NAME	

--10. Display team name and total matches played by its players.

	SELECT TEAM_NAME,PLAYER_FIRST_NAME,PLAYER_MATCHES_PLAYED
	FROM TEAM T INNER JOIN PLAYER P
	ON T.TEAM_ID = P.TEAM_ID
	GROUP BY TEAM_NAME,PLAYER_FIRST_NAME,PLAYER_MATCHES_PLAYED



						--Part –> B:,

--11. Display stadium city and total number of teams in each city.

	SELECT Stadium_city,TEAM_NAME
	FROM STADIUM S INNER JOIN TEAM T
	ON S.Stadium_id = T.HOME_STADIUM_ID
	GROUP BY Stadium_city,TEAM_NAME

--12. Display team name and average matches played by players in each team.

	SELECT TEAM_NAME,AVG(PLAYER_MATCHES_PLAYED) AS MATCH_PLAYED
	FROM TEAM T INNER JOIN PLAYER P
	ON P.TEAM_ID = T.TEAM_ID
	GROUP BY TEAM_NAME 

--13. Display team name and maximum matches played by any player in each team.

	SELECT TEAM_NAME,MAX(PLAYER_MATCHES_PLAYED) AS MATCH_PLAYED
	FROM TEAM T INNER JOIN PLAYER P
	ON P.TEAM_ID = T.TEAM_ID
	GROUP BY TEAM_NAME 

--14. Display team name and minimum matches played by any player in each team.

	SELECT TEAM_NAME,MIN(PLAYER_MATCHES_PLAYED) AS MATCH_PLAYED
	FROM TEAM T INNER JOIN PLAYER P
	ON P.TEAM_ID = T.TEAM_ID
	GROUP BY TEAM_NAME 

--15. Display stadium name and total number of players playing under teams of that stadium.

	SELECT stadium_name,COUNT(PLAYER_ID) AS NO_PLAYER
	FROM STADIUM S INNER JOIN TEAM T
	ON S.Stadium_id = T.HOME_STADIUM_ID
	INNER JOIN PLAYER P
	ON P.TEAM_ID = T.TEAM_ID
	GROUP BY stadium_name




						--Part –> C:

--16. Display teams having more all-rounders than bowlers.

	SELECT t.TEAM_NAME
	FROM TEAM t
	JOIN PLAYER p ON t.TEAM_ID = p.TEAM_ID
	GROUP BY t.TEAM_ID, t.TEAM_NAME
	HAVING SUM(CASE WHEN p.PLAYER_ROLE = 'All-Rounder' THEN 1 ELSE 0 END) > 
		   SUM(CASE WHEN p.PLAYER_ROLE = 'Bowler' THEN 1 ELSE 0 END);

--17. Display teams where difference between max and min player matches is greater than 5.

	SELECT t.TEAM_NAME
	FROM TEAM t
	JOIN PLAYER p ON t.TEAM_ID = p.TEAM_ID
	GROUP BY t.TEAM_ID, t.TEAM_NAME
	HAVING SUM(CASE WHEN p.PLAYER_ROLE = 'All-Rounder' THEN 1 ELSE 0 END) > 
		   SUM(CASE WHEN p.PLAYER_ROLE = 'Bowler' THEN 1 ELSE 0 END);

--18. Display stadium city and total wins of teams in that city.

	SELECT s.STADIUM_CITY, 
    SUM(t.TEAM_WINS) AS TOTAL_WINS
	FROM STADIUM s JOIN TEAM t 
	ON s.STADIUM_ID = t.HOME_STADIUM_ID
	GROUP BY s.STADIUM_CITY;

--19. Display team name and total number of players for each role (grouped by role).

	SELECT t.TEAM_NAME, p.PLAYER_ROLE, 
    COUNT(p.PLAYER_ID) AS TOTAL_PLAYERS
	FROM TEAM t JOIN PLAYER p
	ON t.TEAM_ID = p.TEAM_ID
	GROUP BY t.TEAM_ID, t.TEAM_NAME, p.PLAYER_ROLE;

--20. Display team name and total number of players whose name starts with A.

	SELECT t.TEAM_NAME, 
    COUNT(p.PLAYER_ID) AS TOTAL_PLAYERS
	FROM TEAM t JOIN PLAYER p 
	ON t.TEAM_ID = p.TEAM_ID
	WHERE p.PLAYER_FIRST_NAME LIKE 'A%'
	GROUP BY t.TEAM_ID, t.TEAM_NAME;