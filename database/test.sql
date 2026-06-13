-- Use the correct database
USE instructor_eval_system;

-- Adding Users (Students, Instructors, Admins)
CALL Add_User('Abebe Kebede', 'abebe.kebede@example.com', 'AbebePass789', 'student'); -- user_id 1
CALL Add_User('Dr. Mesfin Wolde', 'mesfin.wolde@example.com', 'MesfinPass456', 'instructor'); -- user_id 2
CALL Add_User('Admin Bekele', 'admin.bekele@example.com', 'AdminSecurePass', 'admin'); -- user_id 3

-- Additional Ethiopian Users
CALL Add_User('Tigist Lemma', 'tigist.lemma@example.com', 'TigistPass101', 'student'); -- user_id 4
CALL Add_User('Yared Assefa', 'yared.assefa@example.com', 'YaredPass202', 'student'); -- user_id 5
CALL Add_User('Mulugeta Bekele', 'mulugeta.bekele@example.com', 'MulugetaPass303', 'student'); -- user_id 6
CALL Add_User('Selamawit Tesfaye', 'selamawit.tesfaye@example.com', 'SelamawitPass404', 'student'); -- user_id 7
CALL Add_User('Dr. Alemayehu Desta', 'alemayehu.desta@example.com', 'AlemayehuPass505', 'instructor'); -- user_id 8
CALL Add_User('Dr. Getachew Tadesse', 'getachew.tadesse@example.com', 'GetachewPass606', 'instructor'); -- user_id 9

-- Assigning Students to Departments
INSERT INTO Student_Profile (user_id, department) VALUES (1, 'የኮምፒዩተር ሳይንስ'); -- student_id 1
INSERT INTO Student_Profile (user_id, department) VALUES (4, 'የሲቪል ኢንጂነሪንግ'); -- student_id 2
INSERT INTO Student_Profile (user_id, department) VALUES (5, 'የማትሜቲክስ'); -- student_id 3
INSERT INTO Student_Profile (user_id, department) VALUES (6, 'የኤሌክትሪካል ኢንጂነሪንግ'); -- student_id 4
INSERT INTO Student_Profile (user_id, department) VALUES (7, 'የሜካኒካል ኢንጂነሪንግ'); -- student_id 5

-- Assigning Instructors to Departments
INSERT INTO Instructor_Profile (user_id, department) VALUES (2, 'የኢንጂነሪንግ'); -- instructor_id 1
INSERT INTO Instructor_Profile (user_id, department) VALUES (8, 'የፊዚክስ'); -- instructor_id 2
INSERT INTO Instructor_Profile (user_id, department) VALUES (9, 'የሲቪል ኢንጂነሪንግ'); -- instructor_id 3

-- Adding Courses (Using Existing Instructors)
INSERT INTO Courses (course_name, course_code, instructor_id, semester) 
VALUES ('የፕሮግራሚንግ መግቢያ', 'CS101', 1, 'ከፍተኛ ትምህርት 2024'); -- course_id 1

INSERT INTO Courses (course_name, course_code, instructor_id, semester) 
VALUES ('የስላሴ ትንተና', 'CE201', 3, 'ስፕሪንግ 2024'); -- course_id 2

INSERT INTO Courses (course_name, course_code, instructor_id, semester) 
VALUES ('የሂሳብ አንድ', 'MATH101', 3, 'ከፍተኛ ትምህርት 2024'); -- course_id 3

INSERT INTO Courses (course_name, course_code, instructor_id, semester) 
VALUES ('የኤሌክትሪክ አሰራር', 'EE101', 1, 'ስፕሪንግ 2024'); -- course_id 4

-- Enrolling Students in Courses
INSERT INTO Course_Enrollment (student_id, course_id) VALUES (1, 1); -- enrollment_id 1
INSERT INTO Course_Enrollment (student_id, course_id) VALUES (2, 2); -- enrollment_id 2

-- Adding Questions to Question Bank (Using English Categories)
INSERT INTO Question_Bank (question_text, category) 
VALUES ('አስተማሪው በምን ደረጃ ውጤታማ ነው?', 'Teaching Quality'); -- question_id 1

INSERT INTO Question_Bank (question_text, category) 
VALUES ('የኮርስ ይዘት እንዴት ይሳተፋል?', 'Course Content'); -- question_id 2 ✅ Fixed typo

-- Submitting Evaluations (Using Subqueries for Correct IDs)
CALL Submit_Evaluation(
    (SELECT student_id FROM Student_Profile WHERE user_id = 1), 
    (SELECT course_id FROM Courses WHERE course_code = 'CS101'), 
    (SELECT question_id FROM Question_Bank WHERE category = 'Teaching Quality'), 
    4, 'አስተማሪው በጣም ውጤታማ ነው!'
);

CALL Submit_Evaluation(
    (SELECT student_id FROM Student_Profile WHERE user_id = 4), 
    (SELECT course_id FROM Courses WHERE course_code = 'CE201'), 
    (SELECT question_id FROM Question_Bank WHERE category = 'Course Content'), 
    3, 'የኮርስ ይዘት በጣም ጥሩ ነው!'
);

-- Generating Reports (Using Correct Instructor IDs)
INSERT INTO Reports (instructor_id, average_rating, semester) 
VALUES (1, 4.5, 'ከፍተኛ ትምህርት 2024'); -- report_id 1

