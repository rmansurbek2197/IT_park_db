CREATE TABLE IF NOT EXISTS master(
	id SERIAL PRIMARY KEY,
	subject TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS mentors(
	id SERIAL PRIMARY KEY,
	firstname CHARACTER VARYING(20) NOT NULL,
	lastname CHARACTER VARYING(20) NOT NULL,
	master_id INTEGER NOT NULL REFERENCES master(id)
);

CREATE TABLE IF NOT EXISTS groups(
	id SERIAL PRIMARY KEY,
	title VARCHAR(32) NOT NULL,
	mentor_id INTEGER NOT NULL REFERENCES mentors(id)
);

CREATE TABLE IF NOT EXISTS students(
	id SERIAL PRIMARY KEY,
	firstname CHARACTER VARYING(20) NOT NULL,
	lastname CHARACTER VARYING(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS student_groups(
	id SERIAL PRIMARY KEY,
	student_id INTEGER NOT NULL REFERENCES students(id),
	group_id INTEGER NOT NULL REFERENCES groups(id),
	UNIQUE(student_id, group_id)
);

INSERT INTO master (subject) VALUES 
('IT'),
('English');

INSERT INTO mentors (firstname, lastname, master_id) VALUES 
('Azamat', 'Tojiev', 1),
('Nodir', 'Odilov', 1),
('Mahliyo', 'Qalandarova', 2),
('Zuhra', 'Yaqubova', 1),
('Odilbek', 'Matyakubov', 2);

INSERT INTO groups (title, mentor_id) VALUES 
('TQ-IT-0901', 1),
('TQ-EN-0901', 3);

INSERT INTO students (firstname, lastname) VALUES 
('Bobur', 'Ulugbekov'),
('Mansurbek', 'Rajabov'),
('Nurali', 'Xusinov'),
('Hamrozbek', 'Subxonberdiyev'),
('Maksim', 'Kuryazov'),
('Sayidboy', 'Yoldoshov');

INSERT INTO student_groups (student_id, group_id) VALUES 
(1, 1),
(1, 2),
(3, 1),
(4, 2),
(6, 2),
(5, 1);