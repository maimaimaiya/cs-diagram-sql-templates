-- Hotel Room Booking Schema (4 tables, 3 foreign keys)
-- Paste into AIDrawTool ER Studio: https://aidrawtool.com/er-diagram-generator

CREATE TABLE guests (
  guest_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  phone VARCHAR(30),
  email VARCHAR(150) UNIQUE
);

CREATE TABLE room_types (
  room_type_id INTEGER PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  nightly_rate DECIMAL(10,2) NOT NULL
);

CREATE TABLE rooms (
  room_id INTEGER PRIMARY KEY,
  room_type_id INTEGER NOT NULL,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  floor_no INTEGER NOT NULL,
  FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id)
);

CREATE TABLE bookings (
  booking_id INTEGER PRIMARY KEY,
  guest_id INTEGER NOT NULL,
  room_id INTEGER NOT NULL,
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  status VARCHAR(20) NOT NULL,
  FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
  FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
