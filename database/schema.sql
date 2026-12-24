SHOW DATABASES;
CREATE DATABASE veille_hub;
USE veille_hub;
CREATE TABLE trainers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE subjects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    category ENUM('front', 'back', 'bdd', 'outils', 'soft_skills') NOT NULL,
    difficulty TINYINT NOT NULL CHECK (difficulty IN (1, 2, 3)),
    description TEXT,
    creation_date DATE DEFAULT (CURRENT_DATE),
    trainer_id INT NOT NULL,
    FOREIGN KEY (trainer_id)
    REFERENCES trainers(id)
    ON DELETE CASCADE
);

CREATE TABLE learners (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    classe VARCHAR(10) NOT NULL DEFAULT 'A1'
);
CREATE TABLE presentations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    learner_id INT NOT NULL,
    subject_id INT NOT NULL,
    presentation_date DATE DEFAULT(CURRENT_DATE),
    note DECIMAL(4,2) CHECK (note >= 0 AND note <= 20),
    feedback TEXT,
    UNIQUE (learner_id, subject_id),
    FOREIGN KEY (learner_id) REFERENCES learners(id) ON DELETE CASCADE,
    FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE
);



