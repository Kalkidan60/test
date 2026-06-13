## Package Specifications

The provided code does not explicitly define separate PL/SQL packages. Instead, it includes standalone functions and procedures. Here's a breakdown of the specifications for these individual units:

1. Function: hash_password Name:e: hash_password
* Purpose: Securely hashes a given password using the SHA-256 algorInput Parameters:eters:
    * p_password (VARCHAR2): The plain text password to be haReturn Value:
    Value:VARCHAR2: The hexadecimal representation of the SHA-256 hash of the passDependencies:ncies:Requires the DBMS_CRYPTO package and UTL_I18N package. The executing schema needs EXECUTE privilege on DBMS_CRYPTO.

2. Procedure: Simulate_Login

Name:Simulate_Login
Purpose: Authenticates a user by verifying the provided email and password against the stored hashed password in the User_Accounts table. Upon successful authentication, it logs Input Parameters:*Input Parameters:
    * p_email (IN VARCHAR2): The email address of the user attempting to log in.
    * p_password (IN VARCHAR2): The plain text password provFunctionality:
    
    Functionality:
    * Retrieves the user_id from User_Accounts where the email matches and the hashed version of the provided password matches the stored password_hash.
    * Inserts a record into the Audit_Log upon successful login.
    * Handles NO_DATA_FOUND exception for invalid login credentials, logs an error in Error_Log, and raises an 3. Procedure: Add_Userrocedure: Add_User
Purpose: Add_User
Purpose: Registers a new user in the system by adding a record to the User_Accounts table and creatinInput Parameters:
Input Parameters:
    * p_name (IN VARCHAR2): The name of the new user.
    * p_email (IN VARCHAR2): The unique email address of the new user.
    * p_password (IN VARCHAR2): The plain text password for the new user (will be hashed before storage).
    * p_role (IN VARCHAR2): The role of the new user ('student', 'iFunctionality:').
Functionality:
    * Hashes the provided password using the hash_password function.
    * Inserts a new record into User_Accounts with the provided details and the hashed password.
    * Retrieves the generated user_id and inserts a record into Audit_Log indicating user creation.
    * Handles DUP_VAL_ON_INDEX exception for duplicate email addresses and logs o4. Procedure: Submit_Evaluationure: Submit_Evaluation

Name: Submit_Evaluation
Purpose: Allows a student to submit an evaluation for a spInput Parameters:tructor.
Input Parameters:
    * p_student_id (IN NUMBER): The ID of the student submitting the evaluation.
    * p_course_id (IN NUMBER): The ID of the course being evaluated.
    * p_question_id (IN NUMBER): The ID of the question being answered.
    * p_rating (IN NUMBER): The rating provided by the student (1-5).

p_comments (IN VARCHAR2): Optional comments provided by the student.
 Functionality:
    * Checks if the student is enrolled in the specified course by querying Course_Enrollment.
    * Inserts a new record into the Evaluations table with the provided evaluation details.
    * Handles cases where the student is not enrolled in the course, where a duplicate evaluation is submitted for the same student, course, and question, and logs other potential errors
