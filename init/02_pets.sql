
CREATE DATABASE IF NOT EXISTS pet_platform;
USE pet_platform;

CREATE TABLE species (
    species_id INT AUTO_INCREMENT PRIMARY KEY
);

CREATE TABLE species_common_names (
  scn_id INT AUTO_INCREMENT PRIMARY KEY,
  species_id INT NOT NULL,
  common_name VARCHAR(100) NOT NULL UNIQUE,
  FOREIGN KEY (species_id) REFERENCES species(species_id) ON DELETE CASCADE
);

CREATE TABLE species_latin_names (
  sln_id INT AUTO_INCREMENT PRIMARY KEY,
  species_id INT NOT NULL,
  latin_name VARCHAR(100) NOT NULL UNIQUE,
  FOREIGN KEY (species_id) REFERENCES species(species_id) ON DELETE CASCADE
);

CREATE TABLE pets (
    pet_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    species_id INT NOT NULL,
    given_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    description TEXT,
    is_alive BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_pet_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_pet_species FOREIGN KEY (species_id)
        REFERENCES species(species_id)
);

START TRANSACTION;

INSERT INTO species VALUES (1), (2), (3), (4);

INSERT INTO species_common_names (species_id, common_name) VALUES
(1, 'Dog'),
(1, 'Hund'),
(2, 'Cat'),
(2, 'Katt'),
(3, 'Golden Hamster'),
(3, 'Syrisk hamster'),
(4, 'Rabbit'),
(4, 'Kanin');

-- Latin namnes
INSERT INTO species_latin_names (species_id, latin_name) VALUES
(1, 'Canis lupus familiaris'),
(1, 'Canis familiaris'),
(2, 'Felis catus'),
(2, 'Felis silvestris catus'),
(3, 'Mesocricetus auratus'),
(4, 'Oryctolagus cuniculus');

INSERT INTO pets (user_id, species_id, given_name, date_of_birth, description, is_alive) VALUES
(1, 1, 'Crayoneater', '2018-05-12', 'Likes to eat crayons.', TRUE),
(1, 2, 'Keso', '2010-02-20', 'Likes to puke.', FALSE),
(2, 4, 'Kaninen', '2023-11-01', 'Likes to eat dandelions', TRUE);

COMMIT;
