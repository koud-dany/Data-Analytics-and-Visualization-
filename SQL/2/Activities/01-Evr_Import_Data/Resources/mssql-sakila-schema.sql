-- ============================================================
-- Microsoft SQL Server (T-SQL) version of postgres-sakila-schema.sql
-- Converted from PostgreSQL (Sakila Sample Database)
-- Requires SQL Server 2016 or later (for DROP IF EXISTS)
-- Requires SQL Server 2017 or later for STRING_AGG in views
--
-- Key Conversion Notes:
--   SEQUENCE + nextval       -> IDENTITY(1,1)
--   character varying(n)     -> NVARCHAR(n)
--   character(n)             -> NCHAR(n)
--   text                     -> NVARCHAR(MAX)
--   text[] (array)           -> NVARCHAR(MAX)  (comma-separated)
--   tsvector                 -> NVARCHAR(MAX)  (use SQL Server Full-Text if needed)
--   boolean                  -> BIT            (1=true, 0=false)
--   bytea                    -> VARBINARY(MAX)
--   numeric(p,s)             -> DECIMAL(p,s)
--   timestamp without time zone -> DATETIME2
--   DEFAULT now()            -> DEFAULT GETDATE()
--   mpaa_rating ENUM         -> NVARCHAR(5) with CHECK constraint
--   year DOMAIN              -> SMALLINT with CHECK constraint
--   ON DELETE RESTRICT       -> ON DELETE NO ACTION
--   USING btree / gist       -> Removed (implied in SQL Server)
--   group_concat aggregate   -> FOR XML PATH / STRING_AGG pattern
--   INHERITS (table)         -> Explicit column definitions (no inheritance in SQL Server)
--   PROCEDURAL LANGUAGE      -> Removed (not applicable)
--   ALTER TABLE OWNER TO     -> Removed (use SQL Server security)
-- ============================================================

-- ============================================================
-- SECTION 1: Drop views
-- ============================================================
DROP VIEW IF EXISTS dbo.actor_info;
DROP VIEW IF EXISTS dbo.customer_list;
DROP VIEW IF EXISTS dbo.film_list;
DROP VIEW IF EXISTS dbo.nicer_but_slower_film_list;
DROP VIEW IF EXISTS dbo.sales_by_film_category;
DROP VIEW IF EXISTS dbo.sales_by_store;
DROP VIEW IF EXISTS dbo.staff_list;

GO

-- ============================================================
-- SECTION 2: Drop functions and stored procedures
-- ============================================================
DROP PROCEDURE IF EXISTS dbo.rewards_report;
DROP FUNCTION  IF EXISTS dbo.film_in_stock;
DROP FUNCTION  IF EXISTS dbo.film_not_in_stock;
DROP FUNCTION  IF EXISTS dbo.get_customer_balance;
DROP FUNCTION  IF EXISTS dbo.inventory_held_by_customer;
DROP FUNCTION  IF EXISTS dbo.inventory_in_stock;
DROP FUNCTION  IF EXISTS dbo.last_day;

GO

-- ============================================================
-- SECTION 3: Drop tables (reverse dependency order)
-- ============================================================
DROP TABLE IF EXISTS dbo.payment_p2007_06;
DROP TABLE IF EXISTS dbo.payment_p2007_05;
DROP TABLE IF EXISTS dbo.payment_p2007_04;
DROP TABLE IF EXISTS dbo.payment_p2007_03;
DROP TABLE IF EXISTS dbo.payment_p2007_02;
DROP TABLE IF EXISTS dbo.payment_p2007_01;
DROP TABLE IF EXISTS dbo.payment;
DROP TABLE IF EXISTS dbo.rental;
DROP TABLE IF EXISTS dbo.inventory;
DROP TABLE IF EXISTS dbo.film_category;
DROP TABLE IF EXISTS dbo.film_actor;
DROP TABLE IF EXISTS dbo.film;
DROP TABLE IF EXISTS dbo.staff;
DROP TABLE IF EXISTS dbo.store;
DROP TABLE IF EXISTS dbo.customer;
DROP TABLE IF EXISTS dbo.address;
DROP TABLE IF EXISTS dbo.city;
DROP TABLE IF EXISTS dbo.country;
DROP TABLE IF EXISTS dbo.film_category;
DROP TABLE IF EXISTS dbo.category;
DROP TABLE IF EXISTS dbo.language;
DROP TABLE IF EXISTS dbo.actor;

GO

-- ============================================================
-- SECTION 4: Create tables
-- ============================================================

-- ----------------------------------------------------------------
-- actor
-- ----------------------------------------------------------------
CREATE TABLE dbo.actor (
    actor_id    INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE actor_actor_id_seq
    first_name  NVARCHAR(45)    NOT NULL,
    last_name   NVARCHAR(45)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- category
-- ----------------------------------------------------------------
CREATE TABLE dbo.category (
    category_id INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE category_category_id_seq
    name        NVARCHAR(25)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- language
-- ----------------------------------------------------------------
CREATE TABLE dbo.language (
    language_id INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE language_language_id_seq
    name        NCHAR(20)       NOT NULL,                -- character(20) fixed-length
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- film
-- mpaa_rating ENUM -> NVARCHAR(5) with CHECK constraint
-- year DOMAIN     -> SMALLINT with CHECK constraint
-- ----------------------------------------------------------------
CREATE TABLE dbo.film (
    film_id              INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE film_film_id_seq
    title                NVARCHAR(255)   NOT NULL,
    description          NVARCHAR(MAX)   NULL,
    release_year         SMALLINT        NULL
                         CONSTRAINT film_release_year_check CHECK (release_year >= 1901 AND release_year <= 2155),
    language_id          SMALLINT        NOT NULL,
    original_language_id SMALLINT        NULL,
    rental_duration      SMALLINT        NOT NULL DEFAULT 3,
    rental_rate          DECIMAL(4,2)    NOT NULL DEFAULT 4.99,
    length               SMALLINT        NULL,
    replacement_cost     DECIMAL(5,2)    NOT NULL DEFAULT 19.99,
    rating               NVARCHAR(5)     NULL     DEFAULT 'G'
                         CONSTRAINT film_rating_check CHECK (rating IN ('G','PG','PG-13','R','NC-17')),
    last_update          DATETIME2       NOT NULL DEFAULT GETDATE(),
    special_features     NVARCHAR(MAX)   NULL,   -- PostgreSQL text[] -> comma-separated NVARCHAR(MAX)
    fulltext             NVARCHAR(MAX)   NULL     -- PostgreSQL tsvector -> NVARCHAR(MAX)
);

-- ----------------------------------------------------------------
-- film_actor
-- ----------------------------------------------------------------
CREATE TABLE dbo.film_actor (
    actor_id    SMALLINT        NOT NULL,
    film_id     SMALLINT        NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- film_category
-- ----------------------------------------------------------------
CREATE TABLE dbo.film_category (
    film_id     SMALLINT        NOT NULL,
    category_id SMALLINT        NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- country
-- ----------------------------------------------------------------
CREATE TABLE dbo.country (
    country_id  INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE country_country_id_seq
    country     NVARCHAR(50)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- city
-- ----------------------------------------------------------------
CREATE TABLE dbo.city (
    city_id     INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE city_city_id_seq
    city        NVARCHAR(50)    NOT NULL,
    country_id  SMALLINT        NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- address
-- ----------------------------------------------------------------
CREATE TABLE dbo.address (
    address_id  INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE address_address_id_seq
    address     NVARCHAR(50)    NOT NULL,
    address2    NVARCHAR(50)    NULL,
    district    NVARCHAR(20)    NOT NULL,
    city_id     SMALLINT        NOT NULL,
    postal_code NVARCHAR(10)    NULL,
    phone       NVARCHAR(20)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- store  (created before customer/staff due to FK dependency order)
-- ----------------------------------------------------------------
CREATE TABLE dbo.store (
    store_id         INT         NOT NULL IDENTITY(1,1),  -- SEQUENCE store_store_id_seq
    manager_staff_id SMALLINT    NOT NULL,
    address_id       SMALLINT    NOT NULL,
    last_update      DATETIME2   NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- staff
-- ----------------------------------------------------------------
CREATE TABLE dbo.staff (
    staff_id    INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE staff_staff_id_seq
    first_name  NVARCHAR(45)    NOT NULL,
    last_name   NVARCHAR(45)    NOT NULL,
    address_id  SMALLINT        NOT NULL,
    email       NVARCHAR(50)    NULL,
    store_id    SMALLINT        NOT NULL,
    active      BIT             NOT NULL DEFAULT 1,      -- boolean DEFAULT true
    username    NVARCHAR(16)    NOT NULL,
    password    NVARCHAR(40)    NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE(),
    picture     VARBINARY(MAX)  NULL                    -- PostgreSQL bytea -> VARBINARY(MAX)
);

-- ----------------------------------------------------------------
-- customer
-- ----------------------------------------------------------------
CREATE TABLE dbo.customer (
    customer_id INT             NOT NULL IDENTITY(1,1),  -- SEQUENCE customer_customer_id_seq
    store_id    SMALLINT        NOT NULL,
    first_name  NVARCHAR(45)    NOT NULL,
    last_name   NVARCHAR(45)    NOT NULL,
    email       NVARCHAR(50)    NULL,
    address_id  SMALLINT        NOT NULL,
    activebool  BIT             NOT NULL DEFAULT 1,                         -- boolean DEFAULT true
    create_date DATE            NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    last_update DATETIME2       NULL     DEFAULT GETDATE(),
    active      INT             NULL
);

-- ----------------------------------------------------------------
-- inventory
-- ----------------------------------------------------------------
CREATE TABLE dbo.inventory (
    inventory_id INT            NOT NULL IDENTITY(1,1),  -- SEQUENCE inventory_inventory_id_seq
    film_id      SMALLINT       NOT NULL,
    store_id     SMALLINT       NOT NULL,
    last_update  DATETIME2      NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- rental
-- ----------------------------------------------------------------
CREATE TABLE dbo.rental (
    rental_id    INT            NOT NULL IDENTITY(1,1),  -- SEQUENCE rental_rental_id_seq
    rental_date  DATETIME2      NOT NULL,
    inventory_id INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    return_date  DATETIME2      NULL,
    staff_id     SMALLINT       NOT NULL,
    last_update  DATETIME2      NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- payment
-- ----------------------------------------------------------------
CREATE TABLE dbo.payment (
    payment_id   INT            NOT NULL IDENTITY(1,1),  -- SEQUENCE payment_payment_id_seq
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL
);

-- ----------------------------------------------------------------
-- payment partition tables
-- NOTE: PostgreSQL uses table INHERITS for partitioning; SQL Server
-- has no equivalent inheritance. These are standalone tables with
-- CHECK constraints. Use the trg_payment_route trigger (below) to
-- automatically route inserts to the correct partition table.
-- Reads against dbo.payment do NOT include partition rows unless
-- you query each table individually or use the payment_all view.
-- ----------------------------------------------------------------
CREATE TABLE dbo.payment_p2007_01 (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL,
    CONSTRAINT payment_p2007_01_payment_date_check
        CHECK (payment_date >= '2007-01-01' AND payment_date < '2007-02-01')
);

CREATE TABLE dbo.payment_p2007_02 (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL,
    CONSTRAINT payment_p2007_02_payment_date_check
        CHECK (payment_date >= '2007-02-01' AND payment_date < '2007-03-01')
);

CREATE TABLE dbo.payment_p2007_03 (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL,
    CONSTRAINT payment_p2007_03_payment_date_check
        CHECK (payment_date >= '2007-03-01' AND payment_date < '2007-04-01')
);

CREATE TABLE dbo.payment_p2007_04 (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL,
    CONSTRAINT payment_p2007_04_payment_date_check
        CHECK (payment_date >= '2007-04-01' AND payment_date < '2007-05-01')
);

CREATE TABLE dbo.payment_p2007_05 (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL,
    CONSTRAINT payment_p2007_05_payment_date_check
        CHECK (payment_date >= '2007-05-01' AND payment_date < '2007-06-01')
);

CREATE TABLE dbo.payment_p2007_06 (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL,
    CONSTRAINT payment_p2007_06_payment_date_check
        CHECK (payment_date >= '2007-06-01' AND payment_date < '2007-07-01')
);

GO

-- ============================================================
-- SECTION 5: Primary key constraints
-- ============================================================

ALTER TABLE dbo.actor         ADD CONSTRAINT actor_pkey         PRIMARY KEY (actor_id);
ALTER TABLE dbo.address       ADD CONSTRAINT address_pkey       PRIMARY KEY (address_id);
ALTER TABLE dbo.category      ADD CONSTRAINT category_pkey      PRIMARY KEY (category_id);
ALTER TABLE dbo.city          ADD CONSTRAINT city_pkey          PRIMARY KEY (city_id);
ALTER TABLE dbo.country       ADD CONSTRAINT country_pkey       PRIMARY KEY (country_id);
ALTER TABLE dbo.customer      ADD CONSTRAINT customer_pkey      PRIMARY KEY (customer_id);
ALTER TABLE dbo.film          ADD CONSTRAINT film_pkey          PRIMARY KEY (film_id);
ALTER TABLE dbo.film_actor    ADD CONSTRAINT film_actor_pkey    PRIMARY KEY (actor_id, film_id);
ALTER TABLE dbo.film_category ADD CONSTRAINT film_category_pkey PRIMARY KEY (film_id, category_id);
ALTER TABLE dbo.inventory     ADD CONSTRAINT inventory_pkey     PRIMARY KEY (inventory_id);
ALTER TABLE dbo.language      ADD CONSTRAINT language_pkey      PRIMARY KEY (language_id);
ALTER TABLE dbo.payment       ADD CONSTRAINT payment_pkey       PRIMARY KEY (payment_id);
ALTER TABLE dbo.rental        ADD CONSTRAINT rental_pkey        PRIMARY KEY (rental_id);
ALTER TABLE dbo.staff         ADD CONSTRAINT staff_pkey         PRIMARY KEY (staff_id);
ALTER TABLE dbo.store         ADD CONSTRAINT store_pkey         PRIMARY KEY (store_id);

GO

-- ============================================================
-- SECTION 6: Scalar and table-valued functions
-- (Create in dependency order: inventory_in_stock first,
--  then functions that call it)
-- ============================================================

-- ----------------------------------------------------------------
-- inventory_in_stock
-- Returns 1 (true) if the inventory item is available, 0 (false) if rented out.
-- Replaces PostgreSQL: CREATE FUNCTION inventory_in_stock(integer) RETURNS boolean
-- ----------------------------------------------------------------
CREATE FUNCTION dbo.inventory_in_stock (@p_inventory_id INT)
RETURNS BIT
AS
BEGIN
    DECLARE @v_rentals INT;
    DECLARE @v_out     INT;

    -- If no rental rows exist for this item, it is in stock
    SELECT @v_rentals = COUNT(*)
    FROM dbo.rental
    WHERE inventory_id = @p_inventory_id;

    IF @v_rentals = 0
        RETURN 1;

    -- Count open (not yet returned) rentals for this item
    SELECT @v_out = COUNT(r.rental_id)
    FROM dbo.inventory i
    LEFT JOIN dbo.rental r ON i.inventory_id = r.inventory_id
    WHERE i.inventory_id = @p_inventory_id
      AND r.return_date IS NULL;

    IF @v_out > 0
        RETURN 0;
    ELSE
        RETURN 1;
END;

GO

-- ----------------------------------------------------------------
-- inventory_held_by_customer
-- Returns the customer_id currently holding the item, or NULL.
-- Replaces PostgreSQL: CREATE FUNCTION inventory_held_by_customer(integer)
-- ----------------------------------------------------------------
CREATE FUNCTION dbo.inventory_held_by_customer (@p_inventory_id INT)
RETURNS INT
AS
BEGIN
    DECLARE @v_customer_id INT;

    SELECT @v_customer_id = customer_id
    FROM dbo.rental
    WHERE return_date IS NULL
      AND inventory_id = @p_inventory_id;

    RETURN @v_customer_id;
END;

GO

-- ----------------------------------------------------------------
-- film_in_stock
-- Returns a result set of inventory_ids that are in stock for a given film/store.
-- Replaces PostgreSQL: CREATE FUNCTION film_in_stock(integer, integer, OUT integer)
-- ----------------------------------------------------------------
CREATE FUNCTION dbo.film_in_stock (@p_film_id INT, @p_store_id INT)
RETURNS @result TABLE (inventory_id INT)
AS
BEGIN
    INSERT INTO @result (inventory_id)
    SELECT i.inventory_id
    FROM dbo.inventory i
    WHERE i.film_id  = @p_film_id
      AND i.store_id = @p_store_id
      AND dbo.inventory_in_stock(i.inventory_id) = 1;
    RETURN;
END;

GO

-- ----------------------------------------------------------------
-- film_not_in_stock
-- Returns a result set of inventory_ids that are NOT in stock.
-- Replaces PostgreSQL: CREATE FUNCTION film_not_in_stock(integer, integer, OUT integer)
-- ----------------------------------------------------------------
CREATE FUNCTION dbo.film_not_in_stock (@p_film_id INT, @p_store_id INT)
RETURNS @result TABLE (inventory_id INT)
AS
BEGIN
    INSERT INTO @result (inventory_id)
    SELECT i.inventory_id
    FROM dbo.inventory i
    WHERE i.film_id  = @p_film_id
      AND i.store_id = @p_store_id
      AND dbo.inventory_in_stock(i.inventory_id) = 0;
    RETURN;
END;

GO

-- ----------------------------------------------------------------
-- get_customer_balance
-- Returns the net balance owed by a customer as of a given date.
-- Replaces PostgreSQL: CREATE FUNCTION get_customer_balance(integer, timestamp)
-- ----------------------------------------------------------------
CREATE FUNCTION dbo.get_customer_balance (
    @p_customer_id   INT,
    @p_effective_date DATETIME2
)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @v_rentfees DECIMAL(5,2);   -- rental fees
    DECLARE @v_overfees INT;             -- overdue fees (per day)
    DECLARE @v_payments DECIMAL(5,2);   -- payments already made

    -- 1) Sum up rental rates for all rentals up to effective date
    SELECT @v_rentfees = COALESCE(SUM(f.rental_rate), 0)
    FROM dbo.film f
    JOIN dbo.inventory i ON f.film_id = i.film_id
    JOIN dbo.rental    r ON i.inventory_id = r.inventory_id
    WHERE r.rental_date  <= @p_effective_date
      AND r.customer_id   = @p_customer_id;

    -- 2) $1 per overdue day (when return_date - rental_date > rental_duration days)
    SELECT @v_overfees = COALESCE(SUM(
        CASE
            WHEN DATEDIFF(DAY, r.rental_date, r.return_date) > f.rental_duration
            THEN DATEDIFF(DAY, r.rental_date, r.return_date) - f.rental_duration
            ELSE 0
        END
    ), 0)
    FROM dbo.rental    r
    JOIN dbo.inventory i ON r.inventory_id = i.inventory_id
    JOIN dbo.film      f ON i.film_id       = f.film_id
    WHERE r.rental_date  <= @p_effective_date
      AND r.customer_id   = @p_customer_id;

    -- 3) Subtract payments already made before effective date
    SELECT @v_payments = COALESCE(SUM(p.amount), 0)
    FROM dbo.payment p
    WHERE p.payment_date <= @p_effective_date
      AND p.customer_id   = @p_customer_id;

    RETURN @v_rentfees + @v_overfees - @v_payments;
END;

GO

-- ----------------------------------------------------------------
-- last_day
-- Returns the last calendar day of the month for a given datetime.
-- Replaces PostgreSQL: CREATE FUNCTION last_day(timestamp without time zone)
-- Uses built-in EOMONTH() available from SQL Server 2012+
-- ----------------------------------------------------------------
CREATE FUNCTION dbo.last_day (@dt DATETIME2)
RETURNS DATE
AS
BEGIN
    RETURN EOMONTH(@dt);
END;

GO

-- ============================================================
-- SECTION 7: Views
-- NOTE: ORDER BY is not allowed in SQL Server views unless TOP
--       or OFFSET/FETCH is used. ORDER BY clauses from the
--       original PostgreSQL views are removed; apply ORDER BY
--       in your SELECT queries instead.
-- ============================================================

-- ----------------------------------------------------------------
-- actor_info
-- Lists each actor with their categories and film titles.
-- Uses FOR XML PATH to replicate PostgreSQL's group_concat aggregate.
-- ----------------------------------------------------------------
CREATE VIEW dbo.actor_info AS
SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    -- Build "Category: Film1, Film2, ..." strings and concatenate them
    STUFF((
        SELECT DISTINCT ', ' + c.name + ': ' +
            COALESCE(STUFF((
                SELECT ', ' + f.title
                FROM dbo.film         f
                JOIN dbo.film_category fc2 ON f.film_id  = fc2.film_id
                JOIN dbo.film_actor    fa2 ON f.film_id  = fa2.film_id
                WHERE fc2.category_id = c.category_id
                  AND fa2.actor_id    = a.actor_id
                FOR XML PATH(''), TYPE
            ).value('.', 'NVARCHAR(MAX)'), 1, 2, ''), '')
        FROM dbo.film_actor    fa3
        JOIN dbo.film_category fc3 ON fa3.film_id    = fc3.film_id
        JOIN dbo.category      c   ON fc3.category_id = c.category_id
        WHERE fa3.actor_id = a.actor_id
        FOR XML PATH(''), TYPE
    ).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS film_info
FROM dbo.actor a;

GO

-- ----------------------------------------------------------------
-- customer_list
-- Replaces PostgreSQL: CREATE VIEW customer_list AS SELECT ...
-- ----------------------------------------------------------------
CREATE VIEW dbo.customer_list AS
SELECT
    cu.customer_id                          AS id,
    cu.first_name + ' ' + cu.last_name      AS name,
    a.address,
    a.postal_code                           AS [zip code],
    a.phone,
    ci.city,
    co.country,
    CASE WHEN cu.activebool = 1 THEN 'active' ELSE '' END AS notes,
    cu.store_id                             AS sid
FROM dbo.customer cu
JOIN dbo.address a  ON cu.address_id  = a.address_id
JOIN dbo.city    ci ON a.city_id      = ci.city_id
JOIN dbo.country co ON ci.country_id  = co.country_id;

GO

-- ----------------------------------------------------------------
-- film_list
-- Lists films with category and all actor names.
-- Uses FOR XML PATH to replicate group_concat.
-- ----------------------------------------------------------------
CREATE VIEW dbo.film_list AS
SELECT
    f.film_id       AS fid,
    f.title,
    f.description,
    c.name          AS category,
    f.rental_rate   AS price,
    f.length,
    f.rating,
    STUFF((
        SELECT ', ' + a.first_name + ' ' + a.last_name
        FROM dbo.film_actor fa
        JOIN dbo.actor      a  ON fa.actor_id = a.actor_id
        WHERE fa.film_id = f.film_id
        FOR XML PATH(''), TYPE
    ).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS actors
FROM dbo.category      c
LEFT JOIN dbo.film_category fc ON c.category_id  = fc.category_id
LEFT JOIN dbo.film          f  ON fc.film_id      = f.film_id
WHERE f.film_id IS NOT NULL;

GO

-- ----------------------------------------------------------------
-- nicer_but_slower_film_list
-- Same as film_list but actor names are title-cased.
-- ----------------------------------------------------------------
CREATE VIEW dbo.nicer_but_slower_film_list AS
SELECT
    f.film_id       AS fid,
    f.title,
    f.description,
    c.name          AS category,
    f.rental_rate   AS price,
    f.length,
    f.rating,
    STUFF((
        SELECT ', ' +
            UPPER(SUBSTRING(a.first_name, 1, 1)) + LOWER(SUBSTRING(a.first_name, 2, LEN(a.first_name))) +
            ' ' +
            UPPER(SUBSTRING(a.last_name,  1, 1)) + LOWER(SUBSTRING(a.last_name,  2, LEN(a.last_name)))
        FROM dbo.film_actor fa
        JOIN dbo.actor      a  ON fa.actor_id = a.actor_id
        WHERE fa.film_id = f.film_id
        FOR XML PATH(''), TYPE
    ).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS actors
FROM dbo.category      c
LEFT JOIN dbo.film_category fc ON c.category_id  = fc.category_id
LEFT JOIN dbo.film          f  ON fc.film_id      = f.film_id
WHERE f.film_id IS NOT NULL;

GO

-- ----------------------------------------------------------------
-- sales_by_film_category
-- Total sales grouped by film category.
-- NOTE: ORDER BY removed (not valid in SQL Server views without TOP).
-- ----------------------------------------------------------------
CREATE VIEW dbo.sales_by_film_category AS
SELECT
    c.name          AS category,
    SUM(p.amount)   AS total_sales
FROM dbo.payment       p
JOIN dbo.rental        r  ON p.rental_id    = r.rental_id
JOIN dbo.inventory     i  ON r.inventory_id  = i.inventory_id
JOIN dbo.film          f  ON i.film_id       = f.film_id
JOIN dbo.film_category fc ON f.film_id       = fc.film_id
JOIN dbo.category      c  ON fc.category_id  = c.category_id
GROUP BY c.name;

GO

-- ----------------------------------------------------------------
-- sales_by_store
-- Total sales by store with city, country and manager name.
-- NOTE: ORDER BY removed (not valid in SQL Server views without TOP).
-- ----------------------------------------------------------------
CREATE VIEW dbo.sales_by_store AS
SELECT
    ci.city + ',' + co.country                  AS store,
    m.first_name + ' ' + m.last_name            AS manager,
    SUM(p.amount)                               AS total_sales
FROM dbo.payment   p
JOIN dbo.rental    r  ON p.rental_id     = r.rental_id
JOIN dbo.inventory i  ON r.inventory_id   = i.inventory_id
JOIN dbo.store     s  ON i.store_id       = s.store_id
JOIN dbo.address   a  ON s.address_id     = a.address_id
JOIN dbo.city      ci ON a.city_id        = ci.city_id
JOIN dbo.country   co ON ci.country_id    = co.country_id
JOIN dbo.staff     m  ON s.manager_staff_id = m.staff_id
GROUP BY co.country, ci.city, s.store_id, m.first_name, m.last_name;

GO

-- ----------------------------------------------------------------
-- staff_list
-- ----------------------------------------------------------------
CREATE VIEW dbo.staff_list AS
SELECT
    s.staff_id                          AS id,
    s.first_name + ' ' + s.last_name   AS name,
    a.address,
    a.postal_code                       AS [zip code],
    a.phone,
    ci.city,
    co.country,
    s.store_id                          AS sid
FROM dbo.staff   s
JOIN dbo.address a  ON s.address_id   = a.address_id
JOIN dbo.city    ci ON a.city_id      = ci.city_id
JOIN dbo.country co ON ci.country_id  = co.country_id;

GO

-- ============================================================
-- SECTION 8: Stored procedures
-- ============================================================

-- ----------------------------------------------------------------
-- rewards_report
-- Returns customers who meet minimum purchase thresholds last month.
-- Replaces PostgreSQL: CREATE FUNCTION rewards_report(...) RETURNS SETOF customer
-- Converted to a stored procedure because it returns a result set.
-- ----------------------------------------------------------------
CREATE PROCEDURE dbo.rewards_report
    @min_monthly_purchases       INT,
    @min_dollar_amount_purchased DECIMAL(5,2)
AS
BEGIN
    SET NOCOUNT ON;

    -- Sanity checks
    IF @min_monthly_purchases = 0
    BEGIN
        RAISERROR('Minimum monthly purchases parameter must be > 0', 16, 1);
        RETURN;
    END;

    IF @min_dollar_amount_purchased = 0.00
    BEGIN
        RAISERROR('Minimum monthly dollar amount purchased parameter must be > $0.00', 16, 1);
        RETURN;
    END;

    DECLARE @last_month_start DATE;
    DECLARE @last_month_end   DATE;

    -- Calculate the first and last day of 3 months ago (mirrors PostgreSQL logic)
    SET @last_month_start = DATEFROMPARTS(
        YEAR(DATEADD(MONTH, -3, GETDATE())),
        MONTH(DATEADD(MONTH, -3, GETDATE())),
        1
    );
    SET @last_month_end = dbo.last_day(CAST(@last_month_start AS DATETIME2));

    -- Temporary table of qualifying customer IDs
    CREATE TABLE #tmpCustomer (customer_id INT NOT NULL PRIMARY KEY);

    INSERT INTO #tmpCustomer (customer_id)
    SELECT p.customer_id
    FROM dbo.payment AS p
    WHERE CAST(p.payment_date AS DATE) BETWEEN @last_month_start AND @last_month_end
    GROUP BY p.customer_id
    HAVING SUM(p.amount)        > @min_dollar_amount_purchased
       AND COUNT(p.customer_id) > @min_monthly_purchases;

    -- Return full customer rows for qualifying customers
    SELECT c.*
    FROM #tmpCustomer AS t
    INNER JOIN dbo.customer AS c ON t.customer_id = c.customer_id;

    DROP TABLE #tmpCustomer;
END;

GO

-- ============================================================
-- SECTION 9: Triggers
-- ============================================================

-- ----------------------------------------------------------------
-- film_fulltext_trigger
-- Keeps the fulltext column updated with a simple title+description
-- concatenation. (PostgreSQL used tsvector_update_trigger; SQL Server
-- Full-Text Indexing is catalog-based and does not use a column trigger.)
-- ----------------------------------------------------------------
CREATE TRIGGER dbo.film_fulltext_trigger
ON dbo.film
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE f
    SET    f.fulltext = f.title + ' ' + ISNULL(f.description, '')
    FROM   dbo.film f
    JOIN   inserted i ON f.film_id = i.film_id;
END;

GO

-- ----------------------------------------------------------------
-- last_updated triggers
-- Replaces PostgreSQL last_updated() trigger function applied to each table.
-- TRIGGER_NESTLEVEL() > 1 guard prevents infinite recursion.
-- ----------------------------------------------------------------
CREATE TRIGGER dbo.trg_last_updated_actor
ON dbo.actor AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE a SET a.last_update = GETDATE()
    FROM dbo.actor a JOIN inserted i ON a.actor_id = i.actor_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_address
ON dbo.address AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE a SET a.last_update = GETDATE()
    FROM dbo.address a JOIN inserted i ON a.address_id = i.address_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_category
ON dbo.category AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE c SET c.last_update = GETDATE()
    FROM dbo.category c JOIN inserted i ON c.category_id = i.category_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_city
ON dbo.city AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE ci SET ci.last_update = GETDATE()
    FROM dbo.city ci JOIN inserted i ON ci.city_id = i.city_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_country
ON dbo.country AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE co SET co.last_update = GETDATE()
    FROM dbo.country co JOIN inserted i ON co.country_id = i.country_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_customer
ON dbo.customer AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE cu SET cu.last_update = GETDATE()
    FROM dbo.customer cu JOIN inserted i ON cu.customer_id = i.customer_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_film
ON dbo.film AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE f SET f.last_update = GETDATE()
    FROM dbo.film f JOIN inserted i ON f.film_id = i.film_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_film_actor
ON dbo.film_actor AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE fa SET fa.last_update = GETDATE()
    FROM dbo.film_actor fa JOIN inserted i ON fa.actor_id = i.actor_id AND fa.film_id = i.film_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_film_category
ON dbo.film_category AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE fc SET fc.last_update = GETDATE()
    FROM dbo.film_category fc JOIN inserted i ON fc.film_id = i.film_id AND fc.category_id = i.category_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_inventory
ON dbo.inventory AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE inv SET inv.last_update = GETDATE()
    FROM dbo.inventory inv JOIN inserted i ON inv.inventory_id = i.inventory_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_language
ON dbo.language AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE l SET l.last_update = GETDATE()
    FROM dbo.language l JOIN inserted i ON l.language_id = i.language_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_rental
ON dbo.rental AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE r SET r.last_update = GETDATE()
    FROM dbo.rental r JOIN inserted i ON r.rental_id = i.rental_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_staff
ON dbo.staff AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE s SET s.last_update = GETDATE()
    FROM dbo.staff s JOIN inserted i ON s.staff_id = i.staff_id;
END;

GO

CREATE TRIGGER dbo.trg_last_updated_store
ON dbo.store AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF TRIGGER_NESTLEVEL() > 1 RETURN;
    UPDATE st SET st.last_update = GETDATE()
    FROM dbo.store st JOIN inserted i ON st.store_id = i.store_id;
END;

GO

-- ----------------------------------------------------------------
-- trg_payment_route  (replaces PostgreSQL payment_insert_p2007_xx RULES)
-- After an insert into dbo.payment, if the payment_date falls within
-- a 2007 monthly range, the row is copied to the partition table and
-- deleted from the base payment table.
-- Rows outside Jan-Jun 2007 remain in dbo.payment.
-- ----------------------------------------------------------------
CREATE TRIGGER dbo.trg_payment_route
ON dbo.payment
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- January 2007
    INSERT INTO dbo.payment_p2007_01 (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
    SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
    FROM inserted
    WHERE payment_date >= '2007-01-01' AND payment_date < '2007-02-01';

    DELETE FROM dbo.payment
    WHERE payment_id IN (SELECT payment_id FROM inserted WHERE payment_date >= '2007-01-01' AND payment_date < '2007-02-01');

    -- February 2007
    INSERT INTO dbo.payment_p2007_02 (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
    SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
    FROM inserted
    WHERE payment_date >= '2007-02-01' AND payment_date < '2007-03-01';

    DELETE FROM dbo.payment
    WHERE payment_id IN (SELECT payment_id FROM inserted WHERE payment_date >= '2007-02-01' AND payment_date < '2007-03-01');

    -- March 2007
    INSERT INTO dbo.payment_p2007_03 (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
    SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
    FROM inserted
    WHERE payment_date >= '2007-03-01' AND payment_date < '2007-04-01';

    DELETE FROM dbo.payment
    WHERE payment_id IN (SELECT payment_id FROM inserted WHERE payment_date >= '2007-03-01' AND payment_date < '2007-04-01');

    -- April 2007
    INSERT INTO dbo.payment_p2007_04 (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
    SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
    FROM inserted
    WHERE payment_date >= '2007-04-01' AND payment_date < '2007-05-01';

    DELETE FROM dbo.payment
    WHERE payment_id IN (SELECT payment_id FROM inserted WHERE payment_date >= '2007-04-01' AND payment_date < '2007-05-01');

    -- May 2007
    INSERT INTO dbo.payment_p2007_05 (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
    SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
    FROM inserted
    WHERE payment_date >= '2007-05-01' AND payment_date < '2007-06-01';

    DELETE FROM dbo.payment
    WHERE payment_id IN (SELECT payment_id FROM inserted WHERE payment_date >= '2007-05-01' AND payment_date < '2007-06-01');

    -- June 2007
    INSERT INTO dbo.payment_p2007_06 (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
    SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
    FROM inserted
    WHERE payment_date >= '2007-06-01' AND payment_date < '2007-07-01';

    DELETE FROM dbo.payment
    WHERE payment_id IN (SELECT payment_id FROM inserted WHERE payment_date >= '2007-06-01' AND payment_date < '2007-07-01');
END;

GO

-- ============================================================
-- SECTION 10: Indexes
-- USING btree / USING gist removed (SQL Server index type is
-- inferred automatically; use full-text catalogs for text search).
-- ============================================================

-- film fulltext column (replaces gist index on tsvector)
-- For production, consider SQL Server Full-Text Indexing instead.
CREATE INDEX film_fulltext_idx            ON dbo.film     (film_id);

-- Actor
CREATE INDEX idx_actor_last_name          ON dbo.actor    (last_name);

-- Customer
CREATE INDEX idx_fk_address_id            ON dbo.customer (address_id);
CREATE INDEX idx_fk_store_id              ON dbo.customer (store_id);
CREATE INDEX idx_last_name                ON dbo.customer (last_name);

-- Address
CREATE INDEX idx_fk_city_id               ON dbo.address  (city_id);

-- City
CREATE INDEX idx_fk_country_id            ON dbo.city     (country_id);

-- Payment
CREATE INDEX idx_fk_customer_id           ON dbo.payment  (customer_id);
CREATE INDEX idx_fk_staff_id              ON dbo.payment  (staff_id);

-- Partition payment tables
CREATE INDEX idx_fk_payment_p2007_01_customer_id ON dbo.payment_p2007_01 (customer_id);
CREATE INDEX idx_fk_payment_p2007_01_staff_id    ON dbo.payment_p2007_01 (staff_id);
CREATE INDEX idx_fk_payment_p2007_02_customer_id ON dbo.payment_p2007_02 (customer_id);
CREATE INDEX idx_fk_payment_p2007_02_staff_id    ON dbo.payment_p2007_02 (staff_id);
CREATE INDEX idx_fk_payment_p2007_03_customer_id ON dbo.payment_p2007_03 (customer_id);
CREATE INDEX idx_fk_payment_p2007_03_staff_id    ON dbo.payment_p2007_03 (staff_id);
CREATE INDEX idx_fk_payment_p2007_04_customer_id ON dbo.payment_p2007_04 (customer_id);
CREATE INDEX idx_fk_payment_p2007_04_staff_id    ON dbo.payment_p2007_04 (staff_id);
CREATE INDEX idx_fk_payment_p2007_05_customer_id ON dbo.payment_p2007_05 (customer_id);
CREATE INDEX idx_fk_payment_p2007_05_staff_id    ON dbo.payment_p2007_05 (staff_id);
CREATE INDEX idx_fk_payment_p2007_06_customer_id ON dbo.payment_p2007_06 (customer_id);
CREATE INDEX idx_fk_payment_p2007_06_staff_id    ON dbo.payment_p2007_06 (staff_id);

-- film_actor
CREATE INDEX idx_fk_film_id               ON dbo.film_actor  (film_id);

-- film
CREATE INDEX idx_fk_language_id           ON dbo.film (language_id);
CREATE INDEX idx_fk_original_language_id  ON dbo.film (original_language_id);
CREATE INDEX idx_title                    ON dbo.film (title);

-- rental
CREATE INDEX idx_fk_inventory_id          ON dbo.rental (inventory_id);

-- inventory
CREATE INDEX idx_store_id_film_id         ON dbo.inventory (store_id, film_id);

-- Unique indexes
CREATE UNIQUE INDEX idx_unq_manager_staff_id
    ON dbo.store (manager_staff_id);

CREATE UNIQUE INDEX idx_unq_rental_rental_date_inventory_id_customer_id
    ON dbo.rental (rental_date, inventory_id, customer_id);

GO

-- ============================================================
-- SECTION 11: Foreign key constraints
-- ON DELETE RESTRICT -> ON DELETE NO ACTION (equivalent in SQL Server)
-- ============================================================

-- address -> city
ALTER TABLE dbo.address
    ADD CONSTRAINT address_city_id_fkey
    FOREIGN KEY (city_id) REFERENCES dbo.city (city_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- city -> country
ALTER TABLE dbo.city
    ADD CONSTRAINT city_country_id_fkey
    FOREIGN KEY (country_id) REFERENCES dbo.country (country_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- customer -> address
ALTER TABLE dbo.customer
    ADD CONSTRAINT customer_address_id_fkey
    FOREIGN KEY (address_id) REFERENCES dbo.address (address_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- customer -> store
ALTER TABLE dbo.customer
    ADD CONSTRAINT customer_store_id_fkey
    FOREIGN KEY (store_id) REFERENCES dbo.store (store_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- film_actor -> actor
ALTER TABLE dbo.film_actor
    ADD CONSTRAINT film_actor_actor_id_fkey
    FOREIGN KEY (actor_id) REFERENCES dbo.actor (actor_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- film_actor -> film
ALTER TABLE dbo.film_actor
    ADD CONSTRAINT film_actor_film_id_fkey
    FOREIGN KEY (film_id) REFERENCES dbo.film (film_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- film_category -> category
ALTER TABLE dbo.film_category
    ADD CONSTRAINT film_category_category_id_fkey
    FOREIGN KEY (category_id) REFERENCES dbo.category (category_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- film_category -> film
ALTER TABLE dbo.film_category
    ADD CONSTRAINT film_category_film_id_fkey
    FOREIGN KEY (film_id) REFERENCES dbo.film (film_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- film -> language (primary language)
ALTER TABLE dbo.film
    ADD CONSTRAINT film_language_id_fkey
    FOREIGN KEY (language_id) REFERENCES dbo.language (language_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- film -> language (original language)
ALTER TABLE dbo.film
    ADD CONSTRAINT film_original_language_id_fkey
    FOREIGN KEY (original_language_id) REFERENCES dbo.language (language_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- inventory -> film
ALTER TABLE dbo.inventory
    ADD CONSTRAINT inventory_film_id_fkey
    FOREIGN KEY (film_id) REFERENCES dbo.film (film_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- inventory -> store
ALTER TABLE dbo.inventory
    ADD CONSTRAINT inventory_store_id_fkey
    FOREIGN KEY (store_id) REFERENCES dbo.store (store_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- payment -> customer
ALTER TABLE dbo.payment
    ADD CONSTRAINT payment_customer_id_fkey
    FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- payment -> rental
ALTER TABLE dbo.payment
    ADD CONSTRAINT payment_rental_id_fkey
    FOREIGN KEY (rental_id) REFERENCES dbo.rental (rental_id)
    ON UPDATE CASCADE ON DELETE SET NULL;

-- payment -> staff
ALTER TABLE dbo.payment
    ADD CONSTRAINT payment_staff_id_fkey
    FOREIGN KEY (staff_id) REFERENCES dbo.staff (staff_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- payment partition tables -> customer / rental / staff
ALTER TABLE dbo.payment_p2007_01 ADD CONSTRAINT payment_p2007_01_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id);
ALTER TABLE dbo.payment_p2007_01 ADD CONSTRAINT payment_p2007_01_rental_id_fkey   FOREIGN KEY (rental_id)   REFERENCES dbo.rental   (rental_id);
ALTER TABLE dbo.payment_p2007_01 ADD CONSTRAINT payment_p2007_01_staff_id_fkey    FOREIGN KEY (staff_id)    REFERENCES dbo.staff    (staff_id);

ALTER TABLE dbo.payment_p2007_02 ADD CONSTRAINT payment_p2007_02_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id);
ALTER TABLE dbo.payment_p2007_02 ADD CONSTRAINT payment_p2007_02_rental_id_fkey   FOREIGN KEY (rental_id)   REFERENCES dbo.rental   (rental_id);
ALTER TABLE dbo.payment_p2007_02 ADD CONSTRAINT payment_p2007_02_staff_id_fkey    FOREIGN KEY (staff_id)    REFERENCES dbo.staff    (staff_id);

ALTER TABLE dbo.payment_p2007_03 ADD CONSTRAINT payment_p2007_03_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id);
ALTER TABLE dbo.payment_p2007_03 ADD CONSTRAINT payment_p2007_03_rental_id_fkey   FOREIGN KEY (rental_id)   REFERENCES dbo.rental   (rental_id);
ALTER TABLE dbo.payment_p2007_03 ADD CONSTRAINT payment_p2007_03_staff_id_fkey    FOREIGN KEY (staff_id)    REFERENCES dbo.staff    (staff_id);

ALTER TABLE dbo.payment_p2007_04 ADD CONSTRAINT payment_p2007_04_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id);
ALTER TABLE dbo.payment_p2007_04 ADD CONSTRAINT payment_p2007_04_rental_id_fkey   FOREIGN KEY (rental_id)   REFERENCES dbo.rental   (rental_id);
ALTER TABLE dbo.payment_p2007_04 ADD CONSTRAINT payment_p2007_04_staff_id_fkey    FOREIGN KEY (staff_id)    REFERENCES dbo.staff    (staff_id);

ALTER TABLE dbo.payment_p2007_05 ADD CONSTRAINT payment_p2007_05_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id);
ALTER TABLE dbo.payment_p2007_05 ADD CONSTRAINT payment_p2007_05_rental_id_fkey   FOREIGN KEY (rental_id)   REFERENCES dbo.rental   (rental_id);
ALTER TABLE dbo.payment_p2007_05 ADD CONSTRAINT payment_p2007_05_staff_id_fkey    FOREIGN KEY (staff_id)    REFERENCES dbo.staff    (staff_id);

ALTER TABLE dbo.payment_p2007_06 ADD CONSTRAINT payment_p2007_06_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id);
ALTER TABLE dbo.payment_p2007_06 ADD CONSTRAINT payment_p2007_06_rental_id_fkey   FOREIGN KEY (rental_id)   REFERENCES dbo.rental   (rental_id);
ALTER TABLE dbo.payment_p2007_06 ADD CONSTRAINT payment_p2007_06_staff_id_fkey    FOREIGN KEY (staff_id)    REFERENCES dbo.staff    (staff_id);

-- rental -> customer
ALTER TABLE dbo.rental
    ADD CONSTRAINT rental_customer_id_fkey
    FOREIGN KEY (customer_id) REFERENCES dbo.customer (customer_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- rental -> inventory
ALTER TABLE dbo.rental
    ADD CONSTRAINT rental_inventory_id_fkey
    FOREIGN KEY (inventory_id) REFERENCES dbo.inventory (inventory_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- rental -> staff
ALTER TABLE dbo.rental
    ADD CONSTRAINT rental_staff_id_fkey
    FOREIGN KEY (staff_id) REFERENCES dbo.staff (staff_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- staff -> address
ALTER TABLE dbo.staff
    ADD CONSTRAINT staff_address_id_fkey
    FOREIGN KEY (address_id) REFERENCES dbo.address (address_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- staff -> store
ALTER TABLE dbo.staff
    ADD CONSTRAINT staff_store_id_fkey
    FOREIGN KEY (store_id) REFERENCES dbo.store (store_id);

-- store -> address
ALTER TABLE dbo.store
    ADD CONSTRAINT store_address_id_fkey
    FOREIGN KEY (address_id) REFERENCES dbo.address (address_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

-- store -> staff (manager)
ALTER TABLE dbo.store
    ADD CONSTRAINT store_manager_staff_id_fkey
    FOREIGN KEY (manager_staff_id) REFERENCES dbo.staff (staff_id)
    ON UPDATE CASCADE ON DELETE NO ACTION;

GO
