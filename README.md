# Football League SQL Database

## Project Overview

This project demonstrates the design, implementation and testing of a relational football league database using PostgreSQL and pgAdmin.

The database manages football teams, players, player groups, venues, match fixtures, results and match actions. SQL queries are used to retrieve meaningful insights into team performance, player statistics and league standings.

## Project Objectives

- Design a structured relational database.
- Apply database normalisation from 1NF to 3NF.
- Develop Entity Relationship Diagrams (ERDs).
- Implement primary and foreign key relationships.
- Populate and validate the database.
- Develop SQL queries to answer analytical questions.

## Technologies Used

- PostgreSQL
- pgAdmin
- SQL
- Lucidchart
- Relational Database Modelling

## Database Structure

The database consists of six interconnected tables.

| Table | Description | Records |
|---|---|---:|
| Team | Football teams | 4 |
| Player_Group | Player group information | 8 |
| Venue | Match locations | 3 |
| Player | Player information | 40 |
| Match | Fixtures and results | 14 |
| Match_Action | Goals and disciplinary events | 45 |
| **Total** | | **114** |

## Technical Skills Demonstrated

- Database design and normalisation
- Entity Relationship Diagrams (ERDs)
- Data dictionaries
- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Primary and foreign keys
- Referential integrity
- SQL joins and table aliases
- Aggregate functions
- GROUP BY and HAVING clauses
- CASE expressions
- Conditional aggregation
- Data validation and testing

## Project Methodology

### 1. Database Design

Designed a relational database schema and normalised the original data to Third Normal Form (3NF) to reduce redundancy and improve data integrity.

### 2. Database Implementation

Implemented six interconnected tables in PostgreSQL using CREATE TABLE statements, primary keys, foreign keys and appropriate constraints.

### 3. Data Population

Used INSERT INTO statements to populate the database with normalised football league data.

### 4. Data Validation

Performed validation checks to confirm:

- Actual row counts matched expected record counts.
- Primary keys contained no duplicate values.
- Foreign key relationships functioned correctly.
- Related records could be retrieved using SQL joins.

### 5. SQL Analysis and Testing

Developed seven SQL test cases to answer the following questions:

1. Which players belong to a specific player group?
2. Which fixtures take place on a specific date?
3. Which players have scored more than two goals?
4. How many yellow and red cards has each team received?
5. Which fixtures are classified as friendly matches?
6. How many league points has each team earned?
7. How are goals scored and conceded distributed across the first and second halves?

## Data Quality and Problem Solving

During the implementation process, several improvements were made:

- Renamed the Group entity to Player_Group to avoid confusion with SQL grouping syntax.
- Expanded the normalisation documentation.
- Identified and addressed a date discrepancy in the Week 6 source data.
- Used appropriate NULL values for friendly matches without recorded results.

## Repository Contents

| File | Description |
|---|---|
| Football_League_Project.sql | Database creation, data insertion, validation and analytical queries |
| SQL_Football_Documentation.pdf | Technical documentation, ER diagrams, data dictionary and testing results |
| README.md | Project overview and implementation instructions |

## How to Run the Project

1. Install PostgreSQL and pgAdmin.
2. Create a new database named `football_league`.
3. Open the Query Tool in pgAdmin.
4. Load the Football_League_Project.sql file.
5. Execute the table creation and data insertion statements.
6. Run the validation and analytical queries to explore the results.

## Business Applications

The techniques demonstrated in this project can be applied to:

- Sports performance analytics
- Relational database management
- Operational reporting
- Data quality assurance
- Business intelligence
- Data-driven decision-making

## Conclusion

This project demonstrates my ability to design, implement, validate and query a relational database using PostgreSQL. It highlights my technical SQL skills, understanding of database architecture and ability to translate information requirements into analytical queries.

## Author

**Mina Bahia**

GitHub: [MinaBahia](https://github.com/MinaBahia)
