DROP TABLE IF EXISTS animal_location;
DROP TABLE IF EXISTS animal;


CREATE TABLE animal (
  id SERIAL PRIMARY KEY,
  species VARCHAR(30) NOT NULL
);

INSERT INTO animal (species)
VALUES
  ('Dog'),
  ('Fish'),
  ('Cat'),
  ('Dolphin');

CREATE TABLE animal_location (
  id SERIAL PRIMARY KEY,
  location VARCHAR(30) NOT NULL,
  animal_id INTEGER NOT NULL,
  FOREIGN KEY (animal_id) REFERENCES animal(id)
);


-- Insert data
INSERT INTO animal_location (location, animal_id)
VALUES
  ('Dog House', 1),
  ('Fish Tank', 2),
  ('Bed', 3),
  ('Ocean', 4);
