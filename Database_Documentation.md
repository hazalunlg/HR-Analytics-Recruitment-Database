
# HR Analytics & Recruitment Database

## 1. Project Overview

This project is a Human Resources Analytics and Recruitment Database developed using PostgreSQL.

The purpose of this project is to manage employee information, recruitment processes, candidate applications, interviews, and employee exits.

The project also includes SQL queries to analyze HR data and generate useful business insights.

All records used in this project are fictional sample data.

## 2. Database Management System

- Database: PostgreSQL
- Database Name: sql_projesi
- Development Environment: pgAdmin 4
- SQL Editor: Visual Studio Code

## 3. Database Tables

The database consists of seven relational tables.

### 3.1 Departments

Stores department information.

- department_id: Primary Key
- department_name: Department name
- location: Department location

### 3.2 Positions

Stores job position information.

- position_id: Primary Key
- department_id: Foreign Key
- position_name: Position name
- employment_type: Employment type
- salary_min: Minimum salary
- salary_max: Maximum salary

### 3.3 Employees

Stores employee information.

- employee_id: Primary Key
- position_id: Foreign Key
- first_name: Employee first name
- last_name: Employee last name
- email: Employee email
- phone: Phone number
- hire_date: Hiring date
- salary: Employee salary
- employment_status: Employment status

### 3.4 Candidates

Stores job candidate information.

- candidate_id: Primary Key
- first_name: Candidate first name
- last_name: Candidate last name
- email: Candidate email
- phone: Phone number
- education_level: Education level
- experience_years: Years of experience
- registration_date: Registration date

### 3.5 Applications

Stores candidate job applications.

- application_id: Primary Key
- candidate_id: Foreign Key
- position_id: Foreign Key
- application_date: Application date
- application_source: Application source
- status: Application status

### 3.6 Interviews

Stores interview information.

- interview_id: Primary Key
- application_id: Foreign Key
- interview_date: Interview date
- interview_type: Interview type
- interviewer_name: Interviewer name
- result: Interview result
- feedback: Interview feedback

### 3.7 Employee Exits

Stores employee exit information.

- exit_id: Primary Key
- employee_id: Foreign Key
- exit_date: Employee exit date
- exit_reason: Exit reason
- exit_type: Exit type

## 4. Table Relationships

The database includes the following relationships:

- One department can have multiple positions.
- One position can have multiple employees.
- One position can receive multiple applications.
- One candidate can submit multiple applications.
- One application can have multiple interviews.
- One employee can have at most one employee exit record.

## 5. SQL Analysis

The project includes SQL queries for:

- Basic data retrieval
- Employee, position and department analysis
- Candidate application analysis
- Interview analysis
- Employee count by department
- Average salary by department
- Applications by position and source
- Application status distribution
- Interview success rate
- Employee exit percentage
- Average time to interview
- Accepted applicants by position

## 6. Project Structure

- database/: Table creation and sample data scripts
- queries/: SQL analysis queries
- documentation/: Project documentation and ER diagram
- screenshots/: Query results and project visuals

## 7. Project Purpose

This project demonstrates relational database design, SQL querying, data analysis, and the use of HR metrics to support business decisions.
