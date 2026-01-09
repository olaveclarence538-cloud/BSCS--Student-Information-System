# BSCS Student Information System

## Introduction
This system manages student information for BSCS programs, allowing CRUD operations on students, courses, and enrollments.

## Database Design
- ER Diagram: Students → Enrollments ← Courses (many-to-many).
- Tables: students, courses, enrollments (see sql/ folder).

## Web Interface
- Main page: Forms for input, tables for display.
- Features: Search, GPA calculator.

## Setup Instructions
1. Install JDK, Tomcat, MySQL.
2. Run sql/create_tables.sql and sql/sample_data.sql in MySQL.
3. Deploy WAR file to Tomcat (or run in IDE).
4. Access at http://localhost:8080/BSCS-Student-Info-System/index.jsp.

## Challenges and Learning
Integrating JDBC with servlets was challenging but taught robust backend handling.

## Screenshots
- main_page.png: Shows the interface.
- form.png: Add student form.