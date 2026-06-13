## Business Rule Implementation Details

The database schema and PL/SQL code implement the following business rules:

1.  Unique Emails: The email column in the User_Accounts table has a UNIQUE constraint, ensuring that each user has a distinct email address. This is further handled in the Add_User procedure to prevent duplicate entries.

2.  Password Security: Passwords are not stored in plain text. The hash_password function uses the SHA-256 hashing algorithm to securely store password hashes in the password_hash column of the User_Accounts table.

3.  Valid User Roles: The role column in the User_Accounts table has a CHECK constraint (CHECK (role IN ('student', 'instructor', 'admin'))), ensuring that only predefined user roles are assigned.

4.  Student Enrollment Required for Evaluation: The Submit_Evaluation procedure checks if the p_student_id exists in the Course_Enrollment table for the given p_course_id before allowing an evaluation to be submitted. This ensures that only enrolled students can evaluate a course.

5.  Unique Evaluations: The Evaluations table has a UNIQUE constraint on the combination of student_id, course_id, and question_id (CONSTRAINT uk_evaluation UNIQUE (student_id, course_id, question_id)), preventing a student from submitting multiple evaluations for the same question within the same course.

6.  Valid Rating Range: The rating column in the Evaluations table has a CHECK constraint (CHECK (rating BETWEEN 1 AND 5)), ensuring that ratings are within the acceptable range.

7.  Instructor-Course Relationship: The Courses table has a foreign key instructor_id referencing the Instructor_Profile table, establishing which instructor is responsible for a particular course.

8.  Data Integrity through Foreign Keys: Foreign key constraints are defined to maintain referential integrity between related tables (e.g., fk_student_user, fk_course_instructor, fk_enrollment_student).

9.  Audit Logging: The Audit_Log table tracks significant user actions like logins and user creation, providing an audit trail for system activity.

10. Error Logging: The Error_Log table captures database errors and application-specific errors, aiding in debugging and system monitoring.

11. Data Archiving: A scheduled job (ARCHIVE_EVALUATIONS_JOB) automatically archives older evaluation data, helping to manage the size of the active Evaluations table.

12. Automatic Primary Key Generation: Sequences are used in conjunction with BEFORE INSERT triggers to automatically generate unique primary key values for each table, simplifying data insertion.

These business rules are enforced through a combination of database constraints, PL/SQL procedures, and scheduled tasks, ensuring the integrity and proper functioning of the Instructor Evaluation System.
