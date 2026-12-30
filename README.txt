FOOTBALL LEAGUE DATABASE – 

PHASE 2 README PROJECT OVERVIEW
This submission contains the implementation and testing of the Football League database developed during Phase 1. 
The database was implemented locally using PostgreSQL and pgAdmin. The submission demonstrates the updated database design, implementation, validation and SQL testing. 

SUBMISSION CONTENTS 
1. SQL_Football_Documentation.pdf This is the main technical documentation for the project. 
It contains: 
- Updates made to the Phase 1 database design 
- Updated ER diagram - Data dictionary
 - Database implementation - DDL and DML scripts
 - Database validation 
- PostgreSQL ER diagram 
- SQL testing 
- Conclusion and reflection 

2. Football_League_Project.sql Contains the SQL scripts required to create and populate the Football League database, including DDL and DML statements. 
3. FootBall_League_Presentation.pdf PDF/document version of the presentation for easy viewing. 
4. Football_League_presentation.mp4 Recorded presentation demonstrating and explaining the database implementation and SQL testing in PostgreSQL/pgAdmin. 

DATABASE INFORMATION 
Database Management System: PostgreSQL
 Database Administration Tool: pgAdmin 
Database Name: football_league 
The database contains six tables: 
- Team 
- Player_Group
- Venue 
- Player
- Match 
- Match_Action 

RECOMMENDED NAVIGATION 
To review the submission: 
1. Open SQL_Football_Documentation.pdf for the complete project documentation. 
2. Open Football_League_Project.sql to review or replicate the PostgreSQL database. 
3. Open FootBall_League_Presentation.pdf for a summary of the project. 
4. Watch Football_League_presentation.mp4 for the recorded walkthrough and demonstration of the implemented database. 

DESIGN NOTES 
The Phase 1 design was reviewed before implementation. 
The entity Group was renamed to Player_Group and Group_ID was renamed to Player_Group_ID to provide clearer SQL naming and avoid confusion with SQL grouping syntax. 
A discrepancy identified in the Week 6 source data was reviewed and documented in the technical documentation.