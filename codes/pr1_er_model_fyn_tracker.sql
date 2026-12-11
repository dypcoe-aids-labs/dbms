-- PR1 - Conceptual design using ER Model, Reducing ER into tables, Normalization
-- Mini project: FYN Client & Project Tracker (tables reduced from the ER diagram, in 3NF)

DROP DATABASE IF EXISTS fyn_tracker;
CREATE DATABASE fyn_tracker;
USE fyn_tracker;

-- Strong entity: Client
CREATE TABLE client (
    client_id    INT PRIMARY KEY AUTO_INCREMENT,
    client_name  VARCHAR(50) NOT NULL,
    business     VARCHAR(50),
    city         VARCHAR(30)
);

-- Multivalued attribute (contact no.) -> separate table
CREATE TABLE client_contact (
    client_id  INT,
    contact_no VARCHAR(15),
    PRIMARY KEY (client_id, contact_no),
    FOREIGN KEY (client_id) REFERENCES client(client_id)
);

-- Strong entity: Package
CREATE TABLE package (
    package_id    INT PRIMARY KEY AUTO_INCREMENT,
    package_name  VARCHAR(30) NOT NULL,
    monthly_price INT CHECK (monthly_price > 0)
);

-- 1:N  Client -> Project and Package -> Project (N side gets the foreign keys)
CREATE TABLE project (
    project_id  INT PRIMARY KEY AUTO_INCREMENT,
    client_id   INT NOT NULL,
    package_id  INT,
    start_date  DATE,
    status      VARCHAR(15) DEFAULT 'Active',
    FOREIGN KEY (client_id)  REFERENCES client(client_id),
    FOREIGN KEY (package_id) REFERENCES package(package_id)
);

-- Strong entity: Team member
CREATE TABLE team_member (
    member_id   INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(30) NOT NULL,
    role        VARCHAR(30)
);

-- M:N  Project <-> Team member -> separate table
CREATE TABLE project_team (
    project_id INT,
    member_id  INT,
    PRIMARY KEY (project_id, member_id),
    FOREIGN KEY (project_id) REFERENCES project(project_id),
    FOREIGN KEY (member_id)  REFERENCES team_member(member_id)
);

-- Weak entity: Shoot (depends on Project)
CREATE TABLE shoot (
    project_id INT,
    shoot_no   INT,
    shoot_date DATE,
    location   VARCHAR(40),
    PRIMARY KEY (project_id, shoot_no),
    FOREIGN KEY (project_id) REFERENCES project(project_id)
);

-- 1:N  Project -> Deliverable
CREATE TABLE deliverable (
    deliverable_id INT PRIMARY KEY AUTO_INCREMENT,
    project_id     INT NOT NULL,
    type           VARCHAR(20),
    due_date       DATE,
    status         VARCHAR(15) DEFAULT 'Pending',
    FOREIGN KEY (project_id) REFERENCES project(project_id)
);

-- 1:N  Project -> Payment
CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL,
    amount     INT CHECK (amount > 0),
    pay_date   DATE,
    mode       VARCHAR(10),
    FOREIGN KEY (project_id) REFERENCES project(project_id)
);

-- Sample data
INSERT INTO client (client_name, business, city) VALUES
('Tushar Jadhav', 'Durva Soup Sadan', 'Pune'),
('Nagraj Rathod', 'Konkani Manus Seafood Mall', 'Ravet'),
('Baldman', 'Baldman Barber', 'Pune');

INSERT INTO client_contact VALUES (1, '9800000001'), (1, '9800000002'), (2, '9800000003');

INSERT INTO package (package_name, monthly_price) VALUES
('Starter', 8000), ('Growth', 15000), ('Premium', 25000);

INSERT INTO project (client_id, package_id, start_date) VALUES
(1, 2, '2026-09-01'), (2, 3, '2026-10-01'), (3, 1, '2026-11-01');

INSERT INTO team_member (member_name, role) VALUES
('Atharva', 'Creative Director'), ('Mohak', 'Co-Founder'), ('Editor 1', 'Video Editor');

INSERT INTO project_team VALUES (1,1), (1,3), (2,1), (2,2), (3,3);

INSERT INTO shoot VALUES (1, 1, '2026-09-05', 'Akurdi'), (1, 2, '2026-09-20', 'Akurdi'), (2, 1, '2026-10-04', 'Ravet');

INSERT INTO deliverable (project_id, type, due_date, status) VALUES
(1, 'Reel', '2026-09-10', 'Done'), (1, 'Post', '2026-09-12', 'Pending'), (2, 'Reel', '2026-10-08', 'Done');

INSERT INTO payment (project_id, amount, pay_date, mode) VALUES
(1, 15000, '2026-09-30', 'UPI'), (2, 25000, '2026-10-31', 'Bank');

SHOW TABLES;
SELECT * FROM client;
SELECT * FROM project;
