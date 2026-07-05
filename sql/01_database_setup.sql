CREATE DATABASE netflix_project;
USE netflix_project;

CREATE TABLE netflix (
    show_id VARCHAR(20),
    type VARCHAR(20),
    title VARCHAR(255),
    director TEXT,
    cast_members TEXT,
    country VARCHAR(255),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT
);

SELECT COUNT(*) AS total_rows
FROM netflix;

SHOW GLOBAL VARIABLES LIKE 'local_infile';


DROP TABLE IF EXISTS netflix;

CREATE TABLE netflix (
    show_id VARCHAR(10),
    type VARCHAR(20),
    title VARCHAR(255),
    director TEXT,
    cast_members TEXT,
    country VARCHAR(255),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT
);

DESCRIBE netflix;

-- Data imported from Python using pandas.to_sql()

