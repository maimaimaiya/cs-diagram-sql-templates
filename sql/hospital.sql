-- Hospital Appointment System (5 tables, 4 foreign keys)
-- Open interactively: https://aidrawtool.com/er-diagram-generator?preset=hospital&view=crowfoot

CREATE TABLE departments (
  department_id INTEGER PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE doctors (
  doctor_id INTEGER PRIMARY KEY,
  department_id INTEGER NOT NULL,
  full_name VARCHAR(100) NOT NULL,
  specialty VARCHAR(80),
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE patients (
  patient_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  phone VARCHAR(30)
);

CREATE TABLE rooms (
  room_id INTEGER PRIMARY KEY,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  floor_no INTEGER
);

CREATE TABLE appointments (
  appointment_id INTEGER PRIMARY KEY,
  patient_id INTEGER NOT NULL,
  doctor_id INTEGER NOT NULL,
  room_id INTEGER,
  scheduled_at DATETIME NOT NULL,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
  FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
