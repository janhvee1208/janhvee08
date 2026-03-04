CREATE DATABASE IF NOT EXISTS employee_db;
USE employee_db;

CREATE TABLE employees (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    PRIMARY KEY (id),
    UNIQUE KEY (email)
);

INSERT INTO employees (name, email, role) VALUES ('Janhvee', 'janhvee@example.com', 'Admin');