-- =========================================
-- Universe Database Full SQL Script
-- Creates database, tables, and inserts all rows
-- Meets freeCodeCamp requirements
-- =========================================

-- 1️⃣ Create the database
CREATE DATABASE universe;

-- 2️⃣ Connect to the database
\c universe;

-- 3️⃣ Create tables

-- Galaxy table
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    galaxy_type VARCHAR(50) NOT NULL,
    distance_from_earth NUMERIC NOT NULL,
    has_life BOOLEAN DEFAULT FALSE
);

-- Star table
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    is_spherical BOOLEAN DEFAULT TRUE,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id)
);

-- Planet table
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    is_spherical BOOLEAN DEFAULT TRUE,
    star_id INT NOT NULL REFERENCES star(star_id)
);

-- Moon table
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    distance_from_earth NUMERIC NOT NULL,
    has_life BOOLEAN DEFAULT FALSE,
    planet_id INT NOT NULL REFERENCES planet(planet_id)
);

-- Comet table
CREATE TABLE comet (
    comet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    tail_length NUMERIC NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE
);

-- 4️⃣ Insert data

-- Galaxies (6 rows)
INSERT INTO galaxy (name, description, galaxy_type, distance_from_earth, has_life) VALUES
('Milky Way', 'Our home galaxy', 'Spiral', 0, TRUE),
('Andromeda', 'Nearest large galaxy', 'Spiral', 2537000, FALSE),
('Triangulum', 'Small spiral galaxy', 'Spiral', 3000000, FALSE),
('Whirlpool', 'Famous spiral galaxy', 'Spiral', 23000000, FALSE),
('Sombrero', 'Edge-on spiral', 'Spiral', 31200000, FALSE),
('Messier 87', 'Giant elliptical galaxy', 'Elliptical', 53000000, FALSE);

-- Stars (6 rows)
INSERT INTO star (name, description, age_in_millions_of_years, is_spherical, galaxy_id) VALUES
('Sun', 'Our star', 4600, TRUE, 1),
('Proxima Centauri', 'Closest star to Sun', 4500, TRUE, 1),
('Sirius', 'Brightest star in sky', 242, TRUE, 1),
('Betelgeuse', 'Red supergiant', 8000, TRUE, 2),
('Rigel', 'Blue supergiant', 9000, TRUE, 2),
('Vega', 'Bright star in Lyra', 455, TRUE, 3);

-- Planets (12 rows)
INSERT INTO planet (name, description, age_in_millions_of_years, is_spherical, star_id) VALUES
('Earth', 'Blue planet', 4500, TRUE, 1),
('Mars', 'Red planet', 4600, TRUE, 1),
('Venus', 'Hot planet', 4500, TRUE, 1),
('Mercury', 'Small planet', 4500, TRUE, 1),
('Proxima b', 'Exoplanet around Proxima Centauri', 4500, TRUE, 2),
('Sirius b1', 'Exoplanet around Sirius', 242, TRUE, 3),
('Sirius b2', 'Exoplanet around Sirius', 242, TRUE, 3),
('Betelgeuse b', 'Planet around Betelgeuse', 8000, TRUE, 4),
('Rigel b', 'Planet around Rigel', 9000, TRUE, 5),
('Vega b', 'Planet around Vega', 455, TRUE, 6),
('Vega c', 'Second planet around Vega', 455, TRUE, 6),
('Vega d', 'Third planet around Vega', 455, TRUE, 6);

-- Moons (20 rows)
INSERT INTO moon (name, description, distance_from_earth, has_life, planet_id) VALUES
('Moon', 'Earth''s moon', 0.384, FALSE, 1),
('Phobos', 'Mars moon', 0.000009, FALSE, 2),
('Deimos', 'Mars moon', 0.000023, FALSE, 2),
('Venus I', 'Fictional moon of Venus', 0.0001, FALSE, 3),
('Venus II', 'Fictional moon of Venus', 0.0002, FALSE, 3),
('Mercury I', 'Fictional moon of Mercury', 0.00005, FALSE, 4),
('Proxima b I', 'Moon of Proxima b', 4.2, FALSE, 5),
('Sirius b1 I', 'Moon of Sirius b1', 8.6, FALSE, 6),
('Sirius b1 II', 'Moon of Sirius b1', 8.7, FALSE, 6),
('Sirius b2 I', 'Moon of Sirius b2', 8.6, FALSE, 7),
('Betelgeuse b I', 'Moon of Betelgeuse b', 642.5, FALSE, 8),
('Rigel b I', 'Moon of Rigel b', 860, FALSE, 9),
('Vega b I', 'Moon of Vega b', 25, FALSE, 10),
('Vega c I', 'Moon of Vega c', 25, FALSE, 11),
('Vega c II', 'Moon of Vega c', 25.1, FALSE, 11),
('Vega d I', 'Moon of Vega d', 25.2, FALSE, 12),
('Vega d II', 'Moon of Vega d', 25.3, FALSE, 12),
('Vega d III', 'Moon of Vega d', 25.4, FALSE, 12),
('Vega d IV', 'Moon of Vega d', 25.5, FALSE, 12),
('Vega d V', 'Moon of Vega d', 25.6, FALSE, 12);

-- Comets (3 rows)
INSERT INTO comet (name, description, tail_length, is_visible) VALUES
('Halley', 'Famous periodic comet', 24.0, TRUE),
('Encke', 'Short-period comet', 8.0, TRUE),
('Hale-Bopp', 'Bright comet in 1997', 40.0, TRUE);

