-- Active: 1760942016873@@localhost@5432@personnal_work_managment
CREATE DATABASE personnal_work_managment;

CREATE TABLE WORK_USER (
    id_user serial primary key,
    firstname VARCHAR(60) NOT NULL,
    lastname VARCHAR(60) NOT NULL,
    username VARCHAR(60) NOT NULL,
    email VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    birthdate DATE,
    biography TEXT,
    profile_picture_url VARCHAR(50)

);

CREATE TYPE task_status AS ENUM ('finish','in late','in progress','blocked');

CREATE TABLE Task (
    id_task SERIAL PRIMARY KEY,
    title VARCHAR(50),
    description VARCHAR(50),
    start_date DATE,
    end_date DATE,
    date DATE,
    Created_at TIMESTAMP DEFAULT CURRENT_DATE,
    Updated_at TIMESTAMP DEFAULT CURRENT_DATE,
    status task_status,
    id_user int,
    CONSTRAINT fk_user FOREIGN KEY (id_user) REFERENCES WORK_USER(id_user),
    id_category int,
    CONSTRAINT fk_category FOREIGN KEY (id_category) REFERENCES Category(id_category)

);

CREATE TABLE Category (
    id_category SERIAL PRIMARY KEY,
    category_name VARCHAR(50),
    color_category VARCHAR(50)
);

CREATE TABLE Notification (
    id_notification serial primary key,
    title VARCHAR(50) NOT NULL,
    description VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_DATE

);


CREATE TABLE Skills (
    id_skills SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    id_user int,
    CONSTRAINT fk_user FOREIGN KEY (id_user) REFERENCES WORK_USER(id_user)
);

CREATE TABLE notifications (
    id_notifications serial PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_DATE,
    is_read BOOLEAN,
    id_user int,
    CONSTRAINT fk_user FOREIGN KEY (id_user) REFERENCES WORK_USER(id_user)

);

CREATE TABLE summary (
    id_summary serial PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    contains TEXT,
    path VARCHAR(512) NOT NULL,
    mimetype VARCHAR(255) NOT NULL,
    size INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_DATE,
    upload_date_time TIMESTAMP DEFAULT CURRENT_DATE,
    id_user int,
    CONSTRAINT fk_user FOREIGN KEY (id_user) REFERENCES WORK_USER(id_user)
);

CREATE TABLE Team (
    id_team SERIAL PRIMARY KEY,
    name VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_DATE

);

Create TABLE join_on (
    role VARCHAR(100),
    date TIMESTAMP DEFAULT CURRENT_DATE,
    id_team int,
    id_user int,
    CONSTRAINT fk_team FOREIGN KEY (id_team) REFERENCES TEAM(id_team),
    CONSTRAINT fk_user FOREIGN KEY (id_user) REFERENCES WORK_USER(id_user)
    
);


CREATE TABLE Project (
    id_project SERIAL PRIMARY KEY,
    name_project VARCHAR(50),
    description TEXT,
    status task_status,
    id_team int,
    CONSTRAINT fk_team FOREIGN KEY (id_team) REFERENCES Team(id_team)
);

CREATE TABLE MESSAGE (
    id_message SERIAL PRIMARY KEY,
    CREATION_DATE TIMESTAMP DEFAULT CURRENT_DATE,
    CONTENT TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    id_team int,
    id_user int,
    CONSTRAINT fk_team FOREIGN KEY (id_team) REFERENCES Team(id_team),
    CONSTRAINT fk_user FOREIGN KEY (id_user) REFERENCES WORK_USER(id_user)

);

SELECT * FROM WORK_USER;
INSERT INTO WORK_USER (firstname, lastname, username, email, password) VALUES ('firstname', 'lastname', 'username', 'email','password');



SELECT * FROM WORK_USER where email = 'emilyFry@gmail.com'
