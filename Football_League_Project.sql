-------------------------
-- DDL: TABLE CREATION --
-------------------------
-- TEAM TABLE
CREATE TABLE Team (
    Team_ID VARCHAR PRIMARY KEY,
    Team_Name VARCHAR NOT NULL
);


-- 2. GROUP TABLE
CREATE TABLE Player_Group (
    Player_Group_ID VARCHAR PRIMARY KEY,
    Group_Name VARCHAR NOT NULL
);



-- 3. VENUE TABLE
CREATE TABLE Venue (
    Venue_ID VARCHAR PRIMARY KEY,
    Venue_Name VARCHAR NOT NULL
);

-- 4. PLAYER TABLE
CREATE TABLE Player (
    Player_ID VARCHAR PRIMARY KEY,
    Consultant_ID INT NOT NULL,
    Player_Name VARCHAR NOT NULL,
    Team_ID VARCHAR NOT NULL,
    Player_Group_ID VARCHAR NOT NULL,

    FOREIGN KEY (Team_ID) REFERENCES Team(Team_ID),
    FOREIGN KEY (Player_Group_ID) REFERENCES Player_Group(Player_Group_ID)
);

-- 5. MATCH TABLE

CREATE TABLE Match (
    Match_ID VARCHAR PRIMARY KEY,
    Match_Week INT,
    Match_Date DATE NOT NULL,
    Match_Time TIME NOT NULL,
    Home_Team_ID VARCHAR NOT NULL,
    Away_Team_ID VARCHAR NOT NULL,
    Venue_ID VARCHAR NOT NULL,
    Match_Type VARCHAR NOT NULL,
    Home_Score INT,
    Away_Score INT,

    FOREIGN KEY (Home_Team_ID) REFERENCES Team(Team_ID),
    FOREIGN KEY (Away_Team_ID) REFERENCES Team(Team_ID),
    FOREIGN KEY (Venue_ID) REFERENCES Venue(Venue_ID)
);

-- 6. MATCH ACTION TABLE

CREATE TABLE Match_Action (
    Action_ID VARCHAR PRIMARY KEY,
    Match_ID VARCHAR NOT NULL,
    Player_ID VARCHAR NOT NULL,
    Action VARCHAR NOT NULL,
    Minute INT NOT NULL,

    FOREIGN KEY (Match_ID) REFERENCES Match(Match_ID),
    FOREIGN KEY (Player_ID) REFERENCES Player(Player_ID)
);


---------------------------
--DML- INSERTING THE DATA
---------------------------

--Team------------------------------
INSERT INTO Team (Team_ID, Team_Name)
VALUES
	('T001', 'Data Masters'),
	('T002', 'BI Gods'),
	('T003', 'Vis Wizards'),
	('T004', 'Data Cleaners');

SELECT * FROM Team;

--Player Group--------------------------------------
INSERT INTO Player_Group (Player_Group_ID, Group_Name)
VALUES
	('G001', 'Cohort 4'),
	('G002', 'Cohort 5'),
	('G003', 'Cohort 6'),
	('G004','Cohort 7'),
	('G005', 'Bench'),
	('G006','Training Team'),
	('G007', 'HR'),
	('G008', 'Consultants');

SELECT * FROM Player_Group;

-- Venue--------------------------------
INSERT INTO Venue (Venue_ID, Venue_Name)
VALUES
	('V001', 'Wimbledon 1'),
	('V002', 'Wimbledon 2'),
	('V003', 'Wimbledon 3');

SELECT * FROM Venue;

--Player------------------------------------------------------------
INSERT INTO Player
    (Player_ID, Consultant_ID, Player_Name, Team_ID, Player_Group_ID)
VALUES
    ('P001', 200, 'Aedan Petty', 'T001', 'G001'),
    ('P002', 201, 'Aliza Santos', 'T001', 'G003'),
    ('P003', 201, 'Kaylynn Vaughan', 'T001', 'G006'),
    ('P004', 202, 'Arjun Bauer', 'T001', 'G004'),
    ('P005', 202, 'Lilian Huber', 'T001', 'G002'),
    ('P006', 203, 'Lizeth Roberts', 'T001', 'G006'),
    ('P007', 203, 'Nathan Mcdowell', 'T001', 'G007'),
    ('P008', 204, 'Alvin Ali', 'T001', 'G008'),
    ('P009', 204, 'Jordin Christensen', 'T001', 'G007'),
    ('P010', 205, 'Saul Blevins', 'T001', 'G007'),

    ('P011', 205, 'Carina Meza', 'T002', 'G002'),
    ('P012', 206, 'Isabelle Campos', 'T002', 'G005'),
    ('P013', 206, 'Kyleigh Phelps', 'T002', 'G001'),
    ('P014', 207, 'Angela Wong', 'T002', 'G007'),
    ('P015', 207, 'Kole Rojas', 'T002', 'G007'),
    ('P016', 208, 'Martha Potts', 'T002', 'G004'),
    ('P017', 208, 'Tomas Powell', 'T002', 'G006'),
    ('P018', 209, 'Paxton Clarke', 'T002', 'G005'),
    ('P019', 209, 'Jamya Dodson', 'T002', 'G008'),
    ('P020', 210, 'Georgia Clements', 'T002', 'G008'),

    ('P021', 210, 'Edwin Crawford', 'T003', 'G002'),
    ('P022', 211, 'Malachi Osborn', 'T003', 'G008'),
    ('P023', 211, 'Zion Kent', 'T003', 'G002'),
    ('P024', 212, 'Anahi Reyes', 'T003', 'G005'),
    ('P025', 212, 'Maddox Cabrera', 'T003', 'G008'),
    ('P026', 213, 'Brody Gutierrez', 'T003', 'G004'),
    ('P027', 213, 'Hayley Stevenson', 'T003', 'G003'),
    ('P028', 214, 'Kamora Sanchez', 'T003', 'G008'),
    ('P029', 214, 'Livia Holmes', 'T003', 'G006'),
    ('P030', 215, 'Tanner Jenkins', 'T003', 'G008'),

    ('P031', 215, 'Madelyn Meadows', 'T004', 'G005'),
    ('P032', 216, 'Paola Wilkerson', 'T004', 'G003'),
    ('P033', 216, 'Jared Patton', 'T004', 'G006'),
    ('P034', 217, 'Pierre Washington', 'T004', 'G008'),
    ('P035', 217, 'Dominik Cochran', 'T004', 'G004'),
    ('P036', 218, 'Miya Skinner', 'T004', 'G004'),
    ('P037', 218, 'Mara Barnett', 'T004', 'G005'),
    ('P038', 219, 'Cornelius Dodson', 'T004', 'G002'),
    ('P039', 219, 'Ashleigh Kaiser', 'T004', 'G006'),
    ('P040', 220, 'Weston Meza', 'T004', 'G006');

SELECT * FROM player;

--Match-------------------------------------------------------------------------
INSERT INTO Match
    (Match_ID, Match_Week, Match_Date, Match_Time,
     Home_Team_ID, Away_Team_ID, Venue_ID, Match_Type,
     Home_Score, Away_Score)
VALUES
    ('M001', 1, '2022-10-01', '16:00:00', 'T001', 'T002', 'V001', 'League', 2, 0),
    ('M002', 1, '2022-10-01', '16:00:00', 'T003', 'T004', 'V002', 'League', 1, 1),

    ('M003', 2, '2022-10-08', '16:00:00', 'T001', 'T003', 'V002', 'League', 2, 1),
    ('M004', 2, '2022-10-08', '16:00:00', 'T002', 'T004', 'V003', 'League', 2, 1),

    ('M005', 3, '2022-10-22', '16:00:00', 'T001', 'T004', 'V003', 'League', 0, 0),
    ('M006', 3, '2022-10-22', '16:00:00', 'T002', 'T003', 'V002', 'League', 1, 2),

    ('M007', 4, '2022-10-29', '16:00:00', 'T002', 'T001', 'V001', 'League', 2, 2),
    ('M008', 4, '2022-10-29', '16:00:00', 'T004', 'T003', 'V003', 'League', 1, 2),

    ('M009', 5, '2022-11-05', '16:00:00', 'T003', 'T001', 'V003', 'League', 3, 2),
    ('M010', 5, '2022-11-05', '16:00:00', 'T004', 'T002', 'V001', 'League', 0, 1),

    ('M011', 6, '2022-11-12', '16:00:00', 'T004', 'T001', 'V002', 'League', 2, 0),
    ('M012', 6, '2022-11-12', '16:00:00', 'T003', 'T002', 'V003', 'League', 2, 2),

    ('M013', NULL, '2023-11-12', '16:00:00', 'T004', 'T001', 'V001', 'Friendly', NULL, NULL),
    ('M014', NULL, '2023-11-12', '16:00:00', 'T003', 'T002', 'V003', 'Friendly', NULL, NULL);

SELECT * FROM Match;

--Match_Action-----------------------------------------------------------------------------------
INSERT INTO Match_Action
    (Action_ID, Match_ID, Player_ID, Action, Minute)
VALUES
    ('A001', 'M001', 'P008', 'Goal', 5),
    ('A002', 'M001', 'P007', 'Goal', 80),
    ('A003', 'M001', 'P012', 'Yellow Card', 10),

    ('A004', 'M002', 'P027', 'Goal', 11),
    ('A005', 'M002', 'P030', 'Yellow Card', 30),
    ('A006', 'M002', 'P035', 'Goal', 10),

    ('A007', 'M003', 'P008', 'Goal', 2),
    ('A008', 'M003', 'P008', 'Goal', 88),
    ('A009', 'M003', 'P001', 'Yellow Card', 10),
    ('A010', 'M003', 'P009', 'Yellow Card', 70),
    ('A011', 'M003', 'P027', 'Goal', 85),

    ('A012', 'M004', 'P019', 'Goal', 20),
    ('A013', 'M004', 'P017', 'Goal', 40),
    ('A014', 'M004', 'P035', 'Goal', 30),
    ('A015', 'M004', 'P032', 'Red Card', 40),

    ('A016', 'M005', 'P010', 'Yellow Card', 35),
    ('A017', 'M005', 'P038', 'Yellow Card', 88),

    ('A018', 'M006', 'P019', 'Goal', 5),
    ('A019', 'M006', 'P028', 'Goal', 2),
    ('A020', 'M006', 'P027', 'Goal', 55),

    ('A021', 'M007', 'P019', 'Goal', 1),
    ('A022', 'M007', 'P016', 'Goal', 82),
    ('A023', 'M007', 'P008', 'Goal', 35),
    ('A024', 'M007', 'P003', 'Goal', 77),
    ('A025', 'M007', 'P003', 'Yellow Card', 60),

    ('A026', 'M008', 'P035', 'Goal', 66),
    ('A027', 'M008', 'P035', 'Yellow Card', 10),
    ('A028', 'M008', 'P025', 'Goal', 12),
    ('A029', 'M008', 'P027', 'Goal', 68),

    ('A030', 'M009', 'P029', 'Goal', 20),
    ('A031', 'M009', 'P029', 'Goal', 25),
    ('A032', 'M009', 'P026', 'Goal', 85),
    ('A033', 'M009', 'P023', 'Yellow Card', 30),
    ('A034', 'M009', 'P007', 'Goal', 77),
    ('A035', 'M009', 'P008', 'Goal', 89),

    ('A036', 'M010', 'P032', 'Red Card', 10),
    ('A037', 'M010', 'P019', 'Goal', 75),

    ('A038', 'M011', 'P035', 'Goal', 25),
    ('A039', 'M011', 'P037', 'Goal', 46),
    ('A040', 'M011', 'P001', 'Yellow Card', 62),

    ('A041', 'M012', 'P026', 'Goal', 80),
    ('A042', 'M012', 'P025', 'Goal', 90),
    ('A043', 'M012', 'P019', 'Goal', 29),
    ('A044', 'M012', 'P018', 'Goal', 87),
    ('A045', 'M012', 'P017', 'Yellow Card', 42);

SELECT * FROM Match_Action

------------------
--VALIDATION--
-------------------

-- How many rows are in each table?
SELECT COUNT(*) FROM Team;--4

SELECT COUNT(*) FROM Player_Group;--8

SELECT COUNT(*) FROM Venue;--3

SELECT COUNT(*) FROM Player;--40

SELECT COUNT(*) FROM Match;--14

SELECT COUNT(*) FROM Match_Action;--45


-- Are there any duplicates in the primary keys?
--Player table--
SELECT Player_ID, COUNT(*)
FROM Player
GROUP BY Player_ID
HAVING COUNT(*) > 1;

--Match table--
SELECT Match_ID, COUNT(*)
FROM Match
GROUP BY Match_ID
HAVING COUNT(*) > 1;

-- Match_Action table--
SELECT Action_ID, COUNT(*)
FROM Match_Action
GROUP BY Action_ID
HAVING COUNT(*) > 1;


-- Do the relationships actually work?

--Player, Team and Group relationships--
SELECT
    player.Player_ID,
    player.Player_Name,
    team.Team_Name,
    pgroup.Group_Name
FROM Player AS player
JOIN Team AS team
    ON player.Team_ID = team.Team_ID
JOIN Player_Group AS pgroup
    ON player.Player_Group_ID = pgroup.Player_Group_ID
ORDER BY player.Player_ID asc;

--Match, Venue and Team relationships--
SELECT
	match.Match_ID,
	match.Match_Date,
	home.Team_Name AS "home team", 
	away.Team_Name AS "away team",
	venue.Venue_Name,
	match.Home_Score,
	match.Away_Score
FROM Match AS match
JOIN Team AS home
	ON match.Home_Team_ID= home.Team_ID
JOIN Team AS away
	ON match.Away_Team_ID= away.Team_ID
JOIN Venue as venue
	ON match.Venue_ID = Venue.Venue_ID
ORDER BY match.Match_ID asc;


--Match_Action relationships--

SELECT
	action.Action_ID,
	match.match_ID,
	player.Player_Name,
	action.Action,
	action.Minute
FROM Match_Action AS action
JOIN Player AS player
	ON action.Player_ID = player.Player_ID
JOIN Match AS match
	on action.match_ID = match.Match_ID
ORDER BY action.Action_ID asc;


----------------------
--ASSESSMENT TESTING--
-----------------------
--1.	List all students who play for a particular department (i.e. Cohort 4 group). 
SELECT
	player.Player_Name AS "Player Name",
	pgroup.Group_Name AS "Group Name"
FROM Player AS player
	JOIN Player_Group as pgroup
		ON player.Player_Group_ID = pgroup.Player_Group_ID
WHERE pgroup.Group_Name = 'Cohort 4'
ORDER BY player.Player_Name;


--2.	List all fixtures for a specific date (i.e. 29th of October 2022, including team names and venues). 
SELECT
	m.Match_ID,
	TO_CHAR(m.Match_Date, 'DD Month YYYY') AS "Match Date",
	venue.Venue_Name,
	home.Team_Name AS "Home Team",
	away.Team_Name AS "Away Team"
FROM Match as m
	JOIN Team AS home
		ON m.Home_Team_ID = home.Team_ID
	JOIN Team AS away
		ON m.Away_Team_ID = away.Team_ID
	JOIN Venue as venue
		ON m.Venue_ID = venue.Venue_ID
	WHERE m.Match_Date = '2022-10-29';
	
		
--3.	List all the players who have scored more than 2 goals. 
SELECT player.Player_Name as "player name",
		COUNT (matchA.Action) as "Goals scored"
FROM Player as player
	JOIN Match_Action as matchA
		ON player.Player_ID = matchA.Player_ID
	WHERE matchA.Action ='Goal'
	GROUP BY player.Player_Name
	HAVING COUNT (matchA.Action) > 2;

SELECT
    team.Team_Name AS "Team",
    COUNT(
        CASE
            WHEN matchA.Action = 'Yellow Card' THEN 1
        END
    ) AS "Yellow Cards",
    COUNT(
        CASE
            WHEN matchA.Action = 'Red Card' THEN 1
        END
    ) AS "Red Cards"
FROM Team AS team
JOIN Player
    ON team.Team_ID = Player.Team_ID
JOIN Match_Action AS matchA
    ON Player.Player_ID = matchA.Player_ID
GROUP BY team.Team_Name
ORDER BY team.Team_Name;

--4.	List the number of cards (yellow and red) per team. 
SELECT team.Team_Name AS "Team",
		COUNT (matchA.Action) AS "number of cards per team"
FROM Team AS team
	JOIN Player 
		ON team.Team_ID =Player.Team_ID
	JOIN Match_Action AS matchA
		ON Player.Player_ID = matchA.Player_ID
	WHERE matchA.Action IN ('Red Card', 'Yellow Card')
	GROUP BY team.Team_Name;
		
--5.	Return the games that are going to be played (friendly matches). 
SELECT
	matchg.Match_ID,
	matchg.Match_Date,
	matchg.Match_Time,
	matchg.Match_Type,
	homet.Team_Name AS "Home Team",
	awayt.Team_Name AS "Away Team"
FROM Match AS matchg
	JOIN Team AS homet
		ON matchg.Home_Team_ID = homet.Team_ID
	JOIN Team AS awayt
		ON matchg.Away_Team_ID = awayt.Team_ID
	WHERE matchg.Match_Type = 'Friendly';
	

--6.	The table displays the team's name and the points earned during the tournament. 
SELECT
	t.Team_Name AS "TEAM",
	SUM(
		-- home team 
		CASE 
			WHEN 
			t.Team_ID = m.Home_Team_ID AND
				m.Home_Score > m.Away_Score THEN 3
				 WHEN
					m.Home_Score = m.Away_Score THEN 1	
				
		-- away team
			WHEN
			t.Team_ID = m.Away_Team_ID AND
			m.Away_Score > m.Home_Score THEN 3
				 WHEN
					m.Home_Score = m.Away_Score THEN 1
				ELSE 0
		END) AS "POINTS"
	FROM Team AS t
	JOIN Match as m
		ON m.Home_Team_ID = t.Team_ID
		OR m.Away_Team_ID = t.Team_ID	
GROUP BY t.Team_Name 
ORDER BY "POINTS"desc;
		

--7.	For each team, present the distribution of goals scored and conceded in each half of the match.

SELECT 
	t.Team_Name AS "Team Name",
	COUNT ( 
		CASE 
		WHEN Player.Team_ID = t.Team_ID AND
		matchA.Action = 'Goal' AND matchA.minute <=45 THEN 1 -- first half
		END) as "Goals Scored in First Half",
	COUNT (
		CASE
		   WHEN Player.Team_ID = t.Team_ID AND
		   matchA.Action = 'Goal' AND matchA.minute >45 THEN 1 -- second half
		   END) as "Goals Scored in Second Half ",
	COUNT ( 
		CASE 
		WHEN  Player.Team_ID <> t.team_Id AND matchA.Action = 'Goal' AND 
		matchA.Minute <= 45 THEN 1
		END)  "Goals Conceded in First Half",
	COUNT ( 
		CASE 
		WHEN Player.Team_ID <> t.team_Id AND matchA.Action = 'Goal' AND 
		matchA.Minute > 45 THEN 1
		END)  "Goals Conceded in Second Half"
FROM Team as t
JOIN Match 
		ON Match.Home_Team_ID = t.Team_ID
		OR Match.Away_Team_ID = t.Team_ID
JOIN Match_Action AS matchA
		ON matchA.Match_ID = Match.Match_ID
JOIN Player 
		ON matchA.Player_ID =Player.Player_ID
	GROUP BY t.Team_Name;








