Key Relationships:

* User_Accounts has one-to-one relationships with Student_Profile and Instructor_Profile.
* Instructor_Profile has a one-to-many relationship with Courses (one instructor can teach multiple courses).
* Student_Profile has a many-to-many relationship with Courses through the Course_Enrollment junction table.
* Course_Enrollment has a one-to-many relationship with Evaluations (many evaluations can be submitted for a course enrollment).
* Question_Bank has a one-to-many relationship with Evaluations (one question can be part of many evaluations).
* Instructor_Profile has a one-to-many relationship with Reports (one instructor can have multiple reports over different semesters).
* User_Accounts has a one-to-many relationship with Audit_Log (one user can have multiple audit log entries).


