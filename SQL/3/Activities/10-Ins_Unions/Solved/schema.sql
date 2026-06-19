DROP TABLE IF EXISTS toy;
DROP TABLE IF EXISTS game;

CREATE TABLE toy (
    id SERIAL,
    type VARCHAR,
    name VARCHAR
);

CREATE TABLE game (
    id SERIAL,
    type VARCHAR,
    name VARCHAR
);

INSERT INTO toy (type, name)
VALUES
('sports', 'baseball'),
('adventure', 'staff'),
('sports', 'tennis ball'),
('fun', 'doll');

INSERT INTO game (type, name)
VALUES
('sports', 'tag'),
('adventure', 'Kings Quest'),
('sports', 'tennis'),
('fun', 'Make believe');