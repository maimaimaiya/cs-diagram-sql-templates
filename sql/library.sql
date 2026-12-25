-- Library Management System (5 tables, 4 foreign keys)
-- Open interactively: https://aidrawtool.com/er-diagram-generator?preset=library&view=crowfoot

CREATE TABLE readers (
  reader_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE
);

CREATE TABLE books (
  book_id INTEGER PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  isbn VARCHAR(20) UNIQUE
);

CREATE TABLE copies (
  copy_id INTEGER PRIMARY KEY,
  book_id INTEGER NOT NULL,
  shelf_code VARCHAR(30),
  status VARCHAR(20),
  FOREIGN KEY (book_id) REFERENCES books(book_id)
);

CREATE TABLE librarians (
  librarian_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  staff_no VARCHAR(30) UNIQUE
);

CREATE TABLE loans (
  loan_id INTEGER PRIMARY KEY,
  copy_id INTEGER NOT NULL,
  reader_id INTEGER NOT NULL,
  librarian_id INTEGER NOT NULL,
  borrowed_at DATETIME NOT NULL,
  due_at DATETIME NOT NULL,
  FOREIGN KEY (copy_id) REFERENCES copies(copy_id),
  FOREIGN KEY (reader_id) REFERENCES readers(reader_id),
  FOREIGN KEY (librarian_id) REFERENCES librarians(librarian_id)
);
