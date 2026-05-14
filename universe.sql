DROP TABLE IF EXISTS moon;
DROP TABLE IF EXISTS planet;
DROP TABLE IF EXISTS planet_type;
DROP TABLE IF EXISTS star;
DROP TABLE IF EXISTS galaxy;

CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    description TEXT,
    has_life BOOLEAN NOT NULL,
    age_in_millions_of_years INT,
    distance_from_earth_mly NUMERIC(10, 2)
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    description TEXT,
    has_life BOOLEAN NOT NULL,
    age_in_millions_of_years INT,
    distance_from_earth_ly NUMERIC(10, 2),
    galaxy_id INT REFERENCES galaxy (galaxy_id) NOT NULL
);

CREATE TABLE planet_type (
    planet_type_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    type TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    has_life BOOLEAN NOT NULL,
    age_in_millions_of_years INT,
    star_id INT REFERENCES star (star_id) NOT NULL,
    planet_type_id INT REFERENCES planet_type (planet_type_id) NOT NULL
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    has_life BOOLEAN NOT NULL,
    age_in_millions_of_years INT,
    planet_id INT REFERENCES planet (planet_id) NOT NULL
);

INSERT INTO planet_type (name, type, is_active, description) VALUES
    ('Terrestrial', 'Rocky surface', true, 'Earth-like'),
    ('Gas Giant', 'Hydrogen/Helium', true, 'Large gas mass'),
    ('Ice Giant', 'Oxygen/Carbon', true, 'Frozen volatiles');

INSERT INTO galaxy (name, description, has_life, age_in_millions_of_years, distance_from_earth_mly) VALUES
    ('Milky Way', 'Home spiral', true, 13600, 0.00),
    ('Andromeda', 'Spiral', false, 10000, 2.54),
    ('Sombrero', 'Bright nucleus', false, 13200, 29.00),
    ('Whirlpool', 'Spiral', false, 400, 23.00),
    ('Bode''s Galaxy', 'Black hole', false, 13000, 12.00),
    ('Cigar Galaxy', 'Starburst', false, 10000, 12.00);

INSERT INTO star (name, description, has_life, age_in_millions_of_years, distance_from_earth_ly, galaxy_id) VALUES
    ('Sol', 'G-type', true, 4603, 0.00, 1),
    ('Alpha Centauri', 'Triple', false, 5300, 4.37, 1),
    ('Sirius', 'Bright', false, 242, 8.60, 1),
    ('Betelgeuse', 'Supergiant', false, 10, 642.50, 1),
    ('Rigel', 'Supergiant', false, 8, 864.30, 1),
    ('Vega', '5th Brightest', false, 455, 25.00, 1);

INSERT INTO planet (name, has_life, age_in_millions_of_years, star_id, planet_type_id) VALUES
    ('Mercury', false, 4503, 1, 1), ('Venus', false, 4503, 1, 1), ('Earth', true, 4543, 1, 1),
    ('Mars', false, 4503, 1, 1), ('Jupiter', false, 4503, 1, 2), ('Saturn', false, 4503, 1, 2),
    ('Uranus', false, 4503, 1, 3), ('Neptune', false, 4503, 1, 3), ('Proxima b', false, 4850, 2, 1),
    ('Rigel Prime', false, 8, 5, 2), ('Vega I', false, 455, 6, 1), ('Sirius B-1', false, 242, 3, 3);

INSERT INTO moon (name, has_life, age_in_millions_of_years, planet_id) VALUES
    ('The Moon', false, 4510, 3), ('Phobos', false, 4500, 4), ('Deimos', false, 4500, 4),
    ('Io', false, 4500, 5), ('Europa', false, 4500, 5), ('Ganymede', false, 4500, 5),
    ('Callisto', false, 4500, 5), ('Titan', false, 4500, 6), ('Enceladus', false, 4500, 6),
    ('Mimas', false, 4500, 6), ('Hyperion', false, 4500, 6), ('Iapetus', false, 4500, 6),
    ('Triton', false, 4500, 8), ('Nereid', false, 4500, 8), ('Proteus', false, 4500, 8),
    ('Titania', false, 4500, 7), ('Oberon', false, 4500, 7), ('Umbriel', false, 4500, 7),
    ('Ariel', false, 4500, 7), ('Miranda', false, 4500, 7);
