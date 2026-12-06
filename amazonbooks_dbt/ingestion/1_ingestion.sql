DROP SCHEMA IF EXISTS bronze CASCADE;
CREATE SCHEMA bronze;

CREATE TABLE bronze.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year TEXT,
    publisher TEXT
);

CREATE TABLE bronze.education_levels (
    education_id TEXT,
    name TEXT
);

CREATE TABLE bronze.occupations (
    occupation_id TEXT,
    name TEXT
);

CREATE TABLE bronze.ratings (
    id SERIAL PRIMARY KEY,
    isbn TEXT,
    user_id TEXT,
    rating TEXT,
    datetime TEXT
);

CREATE TABLE bronze.users (
    user_id TEXT,
    f_name TEXT,
    l_name TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    education_id TEXT
);

\COPY bronze.books (isbn, title, author, year, publisher) FROM 'ingestion/data/books.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'WIN1252');
\COPY bronze.education_levels (education_id, name) FROM 'ingestion/data/education_levels.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\COPY bronze.occupations (occupation_id, name) FROM 'ingestion/data/occupations.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\COPY bronze.ratings (isbn, user_id, rating, datetime) FROM 'ingestion/data/ratings.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\COPY bronze.users (user_id, f_name, l_name, age, gender, occupation_id, education_id) FROM 'ingestion/data/users.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');