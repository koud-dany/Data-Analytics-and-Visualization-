-- Two queries for for actors and customer
-- Union of customers
SELECT actor_id AS id, first_name
FROM actor
WHERE actor_id between 1 and 5;

SELECT customer_id AS id, first_name
FROM customer
WHERE customer_id between 6 and 10;

-- Union of customers
SELECT actor_id AS id, first_name
FROM actor
WHERE actor_id between 1 and 5

UNION

SELECT customer_id AS id, first_name
FROM customer
WHERE customer_id between 6 and 10;

-- Two separte queries for toys and games
SELECT id, type
FROM toy;

SELECT id, type
FROM game;

-- Union of toys and game types
SELECT id, type
FROM toy

UNION

SELECT id, type
FROM game;

-- Include duplicate rows
SELECT id, type
FROM toy

UNION ALL

SELECT id, type
FROM game;
