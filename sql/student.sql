-- Student Course Registration System (5 tables, 4 foreign keys)
-- Open interactively: https://aidrawtool.com/er-diagram-generator?preset=student&view=crowfoot

CREATE TABLE students (
  student_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE
);

CREATE TABLE instructors (
  instructor_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  department VARCHAR(80)
);

CREATE TABLE terms (
  term_id INTEGER PRIMARY KEY,
  code VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE courses (
  course_id INTEGER PRIMARY KEY,
  instructor_id INTEGER NOT NULL,
  code VARCHAR(20) UNIQUE,
  title VARCHAR(150) NOT NULL,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
  enrollment_id INTEGER PRIMARY KEY,
  student_id INTEGER NOT NULL,
  course_id INTEGER NOT NULL,
  term_id INTEGER NOT NULL,
  grade VARCHAR(5),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id),
  FOREIGN KEY (term_id) REFERENCES terms(term_id)
);
