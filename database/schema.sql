--  Grant Necessary Privileges
GRANT EXECUTE ON DBMS_CRYPTO TO your_user;
GRANT EXECUTE ON DBMS_SCHEDULER TO your_user;

--  Create Tables
CREATE TABLE User_Accounts (
    user_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    password_hash VARCHAR2(255) NOT NULL,
    role VARCHAR2(20) CHECK (role IN ('student', 'instructor', 'admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Student_Profile (
    student_id NUMBER PRIMARY KEY,
    user_id NUMBER UNIQUE NOT NULL,
    department VARCHAR2(100),
    CONSTRAINT fk_student_user FOREIGN KEY (user_id) REFERENCES User_Accounts(user_id)
);

CREATE TABLE Instructor_Profile (
    instructor_id NUMBER PRIMARY KEY,
    user_id NUMBER UNIQUE NOT NULL,
    department VARCHAR2(100),
    CONSTRAINT fk_instructor_user FOREIGN KEY (user_id) REFERENCES User_Accounts(user_id)
);

CREATE TABLE Courses (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(100) NOT NULL,
    course_code VARCHAR2(20) UNIQUE NOT NULL,
    instructor_id NUMBER NOT NULL,
    semester VARCHAR2(20) NOT NULL,
    CONSTRAINT fk_course_instructor FOREIGN KEY (instructor_id) REFERENCES Instructor_Profile(instructor_id)
);

CREATE TABLE Course_Enrollment (
    enrollment_id NUMBER PRIMARY KEY,
    student_id NUMBER NOT NULL,
    course_id NUMBER NOT NULL,
    enrollment_date DATE DEFAULT SYSDATE,
    CONSTRAINT uk_enrollment UNIQUE (student_id, course_id),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES Student_Profile(student_id),
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Question_Bank (
    question_id NUMBER PRIMARY KEY,
    question_text VARCHAR2(500) NOT NULL,
    category VARCHAR2(50) CHECK (category IN ('Teaching Quality', 'Engagement', 'Course Content')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Evaluations (
    evaluation_id NUMBER PRIMARY KEY,
    student_id NUMBER NOT NULL,
    course_id NUMBER NOT NULL,
    question_id NUMBER NOT NULL,
    rating NUMBER CHECK (rating BETWEEN 1 AND 5),
    comments VARCHAR2(500),
    submission_date DATE DEFAULT SYSDATE,
    CONSTRAINT uk_evaluation UNIQUE (student_id, course_id, question_id),
    CONSTRAINT fk_evaluation_student FOREIGN KEY (student_id) REFERENCES Student_Profile(student_id),
    CONSTRAINT fk_evaluation_course FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    CONSTRAINT fk_evaluation_question FOREIGN KEY (question_id) REFERENCES Question_Bank(question_id)
);

CREATE TABLE Reports (
    report_id NUMBER PRIMARY KEY,
    instructor_id NUMBER NOT NULL,
    average_rating NUMBER(3,2) CHECK (average_rating BETWEEN 1 AND 5),
    semester VARCHAR2(20) NOT NULL,
    generated_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_report_instructor FOREIGN KEY (instructor_id) REFERENCES Instructor_Profile(instructor_id)
);

CREATE TABLE Audit_Log (
    audit_id NUMBER PRIMARY KEY,
    user_id NUMBER,
    action VARCHAR2(100) NOT NULL,
    action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details VARCHAR2(500),
    CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES User_Accounts(user_id)
);

CREATE TABLE Archived_Evaluations (
    archive_id NUMBER PRIMARY KEY,
    evaluation_id NUMBER NOT NULL,
    student_id NUMBER NOT NULL,
    course_id NUMBER NOT NULL,
    question_id NUMBER NOT NULL,
    rating NUMBER,
    comments VARCHAR2(500),
    submission_date DATE,
    archive_date DATE DEFAULT SYSDATE
);

CREATE TABLE Error_Log (
    error_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    error_code VARCHAR2(10),
    error_message VARCHAR2(4000),
    error_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  Create Sequences
CREATE SEQUENCE user_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE student_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE instructor_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE course_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE enrollment_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE question_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE evaluation_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE report_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE archive_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE audit_log_seq START WITH 1 INCREMENT BY 1;

--  Create Triggers
CREATE OR REPLACE TRIGGER user_trg 
BEFORE INSERT ON User_Accounts 
FOR EACH ROW
BEGIN 
    :new.user_id := user_seq.NEXTVAL; 
END;
/

CREATE OR REPLACE TRIGGER audit_log_trg
BEFORE INSERT ON Audit_Log
FOR EACH ROW
BEGIN
    :new.audit_id := audit_log_seq.NEXTVAL;
END;
/

--  Create Function
CREATE OR REPLACE FUNCTION hash_password(p_password VARCHAR2) 
RETURN VARCHAR2 IS
    l_raw RAW(2000);
BEGIN
    l_raw := DBMS_CRYPTO.HASH(UTL_I18N.STRING_TO_RAW(p_password, 'AL32UTF8'), DBMS_CRYPTO.HASH_SH256);
    RETURN RAWTOHEX(l_raw);
END;
/

--  Create Procedures
CREATE OR REPLACE PROCEDURE Add_User (
    p_name IN VARCHAR2,
    p_email IN VARCHAR2,
    p_password IN VARCHAR2,
    p_role IN VARCHAR2
) AS
    v_user_id NUMBER;
BEGIN
    INSERT INTO User_Accounts (name, email, password_hash, role)
    VALUES (p_name, p_email, hash_password(p_password), p_role)
    RETURNING user_id INTO v_user_id;

    INSERT INTO Audit_Log (user_id, action, details)
    VALUES (v_user_id, 'User Created', 'New user ' || p_name || ' added with role ' || p_role);

    COMMIT;
END;
/

--  Create Views
CREATE OR REPLACE VIEW Instructor_Performance AS
SELECT 
    ip.instructor_id,
    ua.name AS instructor_name,
    ip.department,
    c.course_name,
    c.semester,
    NVL(ROUND(AVG(e.rating), 2), 0) AS average_rating,
    COUNT(e.evaluation_id) AS total_evaluations
FROM Instructor_Profile ip
JOIN User_Accounts ua ON ip.user_id = ua.user_id
JOIN Courses c ON c.instructor_id = ip.instructor_id
JOIN Evaluations e ON e.course_id = c.course_id
GROUP BY ip.instructor_id, ua.name, ip.department, c.course_name, c.semester;

-- Create Scheduled Job
BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
        job_name        => 'ARCHIVE_EVALUATIONS_JOB',
        job_type        => 'PLSQL_BLOCK',
        job_action      => 'BEGIN
                              INSERT INTO Archived_Evaluations (
                                  evaluation_id, student_id, course_id, question_id, 
                                  rating, comments, submission_date
                              )
                              SELECT 
                                  evaluation_id, student_id, course_id, question_id,
                                  rating, comments, submission_date
                              FROM Evaluations
                              WHERE submission_date < ADD_MONTHS(SYSDATE, -6);
                              
                              DELETE FROM Evaluations
                              WHERE submission_date < ADD_MONTHS(SYSDATE, -6);
                              
                              COMMIT;
                          END;',
        start_date      => SYSTIMESTAMP,
        repeat_interval => 'FREQ=MONTHLY; BYMONTHDAY=1',
        enabled         => TRUE,
        comments        => 'Monthly job to archive evaluations older than 6 months'
    );
    COMMIT;
END;
/
