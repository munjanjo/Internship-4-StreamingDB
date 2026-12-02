CREATE TYPE title_type AS ENUM ('series', 'movie');
CREATE TYPE age_rating AS ENUM ('U', '12', '15', '18');
CREATE TYPE title_status AS ENUM ('announced', 'available', 'removed');

CREATE TABLE titles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    type title_type NOT NULL,
    release_year INT NOT NULL CHECK (release_year >= 1888),
    production_country VARCHAR(100) NOT NULL,
    age_rating age_rating NOT NULL,
    status title_status NOT NULL DEFAULT 'announced',
    has_trailer BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE title_genres (
    title_id INT NOT NULL REFERENCES titles(id),
    genre_id INT NOT NULL REFERENCES genres(id),
    PRIMARY KEY (title_id, genre_id)
);

CREATE TABLE seasons (
    id SERIAL PRIMARY KEY,
    title_id INT NOT NULL REFERENCES titles(id),
    season_number INT NOT NULL CHECK (season_number > 0),
    release_year INT NOT NULL CHECK (release_year >= 1888),
    UNIQUE (title_id, season_number)
);

CREATE TABLE episodes (
    id SERIAL PRIMARY KEY,
    season_id INT NOT NULL REFERENCES seasons(id),
    name VARCHAR(200) NOT NULL,
    episode_number INT NOT NULL CHECK (episode_number > 0),
    length_minutes INT NOT NULL CHECK (length_minutes > 0),
    UNIQUE (season_id, episode_number)
);
CREATE TYPE role_type AS ENUM ('main', 'supporting', 'guest');

CREATE TABLE people (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    person_id INT NOT NULL REFERENCES people(id),
    title_id INT NOT NULL REFERENCES titles(id),
    character_name VARCHAR(100) NOT NULL,
    role_type role_type NOT NULL,
    UNIQUE (person_id, title_id, character_name, role_type)
);
CREATE TYPE video_quality AS ENUM ('SD', 'HD', 'UHD');

CREATE TABLE plans (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    max_screens INT NOT NULL CHECK (max_screens > 0),
    quality video_quality NOT NULL,
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL CHECK (birth_date <= CURRENT_DATE - INTERVAL '16 years'),
    city VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    country VARCHAR(100) NOT NULL
);