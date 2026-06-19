SELECT * FROM animal;

SELECT * FROM animal_location;

-- Insert error
INSERT INTO animal_location (location, animal_id)
VALUES ('River', 5);

-- Correct insert
INSERT INTO animal (species)
VALUES
  ('Fish');

INSERT INTO animal_location (location, animal_id)
VALUES
  ('River', 5);

SELECT * FROM animal_location;
