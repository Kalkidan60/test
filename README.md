Instructor Evaluation System

Project Overview

The Instructor Evaluation System is designed for universities to allow students to evaluate instructors, generate reports, and provide analytics. 
This system ensures secure user access, dynamic form management, automated evaluation processes, and real-time analytics.
Expected Features

1. Secure User Authentication, Role-Based Access Control & Audit Logging
•	Ensures only authorized users can access the system.
•	Implements role-based access for students, instructors, and admins.
•	Logs all actions for auditing purposes.

2. Dynamic Evaluation Form Management
•	Allows admins to create, modify, and delete evaluation criteria dynamically.

3. Automated Evaluation Submission & Validation
•	Students submit evaluations: Students can submit evaluations for each course (only once per course).
•	Prevent duplicate submissions: Ensures no duplicate submissions are allowed.
•	Validate responses: Ratings must be between 1 and 5.

4. Real-Time Analytics & Reporting
•	Generate instructor performance dashboards: Visual dashboards for instructors to view their performance.
•	Compare scores across departments/semesters: Analytics to compare instructor performance across different departments or semesters.
•	Export reports to file: Option to export reports in various formats (e.g., PDF, CSV).

5. Data Archiving & Historical Analysis
•	Archive old evaluations: Store historical evaluation data for compliance.
•	Allow trend analysis: Enable analysis of instructor performance over multiple years.

Deliverables
1.	Complete SQL scripts: For database object creation (tables, views, etc.).
2.	Test data generation scripts: To populate the database with sample data for testing.
3.	README file: Containing detailed information about:
o	Database schema diagram
o	Package specifications
o	Business rules implementation

Setup Instructions

1.	Database Setup:
o	Execute the provided SQL scripts to create the database and tables.
o	Run the test data generation scripts to populate the database.
2.	Install Dependencies:
o	Ensure you have a web server (e.g., Apache/Nginx) and a database management system (e.g., MySQL/PostgreSQL) installed.
o	Install any required libraries or frameworks as specified in the project (e.g., Node.js, Python, etc.).
3.	Run the Application:
o	Follow the package specifications in the project documentation to deploy the application.
4.	Access the System:
o	Open the application in your browser and log in with the default credentials (if provided in the test data).

Database Schema
The database schema diagram will be included in the project documentation. It typically includes tables for:
•	Users (students, instructors, admins)
•	Evaluations (submission details)
•	Courses and Departments
•	Audit Logs
•	Historical Archives
Business Rules
•	Students can only submit one evaluation per course.
•	Evaluation ratings must be between 1 and 5.
•	Admins have full control over evaluation criteria.
•	Historical data must be archived for compliance and trend analysis.

Contributors

Name                                                 ID  
------------------------------------------------  
1. HENOK ASSEFA ABAKO         -------------------- 2391/16  
2. HIWOT MELESE ABATE         -------------------- 2452/16  
3. IMRAN ERDADO KOTMENA       -------------------- 2483/16  
4. KALKIDAN SHIFERAW AYELE    -------------------- 2549/16  
5. KALKIDAN TAYE ALEMAYEHU    -------------------- 2552/16  
6. KALKIDAN WUDINEH WORKU     -------------------- 0501/15  
7. KENENI TEHA AHMED          -------------------- 2582/16  

Contact
For any inquiries, please reach out to the project maintainers at [kalkidanshiferaw34@gmail.com].
