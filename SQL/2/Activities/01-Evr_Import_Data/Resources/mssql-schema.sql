-- ============================================================

--   character varying(n)          -> NVARCHAR(n)
--   text                          -> NVARCHAR(MAX)
--   text[]  (array)               -> NVARCHAR(MAX)  (store as comma-separated values)
--   tsvector                      -> NVARCHAR(MAX)  (use SQL Server Full-Text Search if needed)
--   boolean                       -> BIT            (1 = true, 0 = false)
--   bytea                         -> VARBINARY(MAX)
--   integer                       -> INT
--   smallint                      -> SMALLINT
--   numeric(p,s)                  -> DECIMAL(p,s)
--   timestamp without time zone   -> DATETIME2
--   date                          -> DATE
--   DEFAULT now()                 -> DEFAULT GETDATE()
-- ============================================================

-- Drop tables if they exist (reverse dependency order)
DROP TABLE IF EXISTS dbo.rental;
DROP TABLE IF EXISTS dbo.payment;
DROP TABLE IF EXISTS dbo.inventory;
DROP TABLE IF EXISTS dbo.film_actor;
DROP TABLE IF EXISTS dbo.film;
DROP TABLE IF EXISTS dbo.customer_list;
DROP TABLE IF EXISTS dbo.customer;
DROP TABLE IF EXISTS dbo.staff;
DROP TABLE IF EXISTS dbo.store;
DROP TABLE IF EXISTS dbo.address;
DROP TABLE IF EXISTS dbo.city;
DROP TABLE IF EXISTS dbo.country;
DROP TABLE IF EXISTS dbo.actor;

GO

-- ----------------------------------------------------------------
-- actor
-- ----------------------------------------------------------------
CREATE TABLE dbo.actor (
    actor_id    INT             NOT NULL,
    first_name  NVARCHAR(45)    NOT NULL,
    last_name   NVARCHAR(45)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()   -- DEFAULT now()
);

-- ----------------------------------------------------------------
-- address
-- ----------------------------------------------------------------
CREATE TABLE dbo.address (
    address_id  INT             NOT NULL,
    address     NVARCHAR(50)    NOT NULL,
    address2    NVARCHAR(50)    NULL,
    district    NVARCHAR(20)    NOT NULL,
    city_id     SMALLINT        NOT NULL,
    postal_code NVARCHAR(10)    NULL,
    phone       NVARCHAR(20)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- city
-- ----------------------------------------------------------------
CREATE TABLE dbo.city (
    city_id     INT             NOT NULL,
    city        NVARCHAR(50)    NOT NULL,
    country_id  SMALLINT        NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- country
-- ----------------------------------------------------------------
CREATE TABLE dbo.country (
    country_id  INT             NOT NULL,
    country     NVARCHAR(50)    NOT NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- customer
-- ----------------------------------------------------------------
CREATE TABLE dbo.customer (
    customer_id INT             NOT NULL,
    store_id    SMALLINT        NOT NULL,
    first_name  NVARCHAR(45)    NOT NULL,
    last_name   NVARCHAR(45)    NOT NULL,
    email       NVARCHAR(50)    NULL,
    address_id  SMALLINT        NOT NULL,
    activebool  BIT             NOT NULL DEFAULT 1,                         -- boolean DEFAULT true
    create_date DATE            NOT NULL DEFAULT CAST(GETDATE() AS DATE),   -- DEFAULT ('now'::text)::date
    last_update DATETIME2       NULL     DEFAULT GETDATE(),
    active      INT             NULL
);

-- ----------------------------------------------------------------
-- customer_list  (flat table; in the full Sakila schema this is a VIEW)
-- ----------------------------------------------------------------
CREATE TABLE dbo.customer_list (
    id          INT             NOT NULL,
    name        NVARCHAR(50)    NOT NULL,
    address     NVARCHAR(50)    NOT NULL,
    zip_code    NVARCHAR(10)    NULL,
    phone       NVARCHAR(20)    NOT NULL,
    city        NVARCHAR(50)    NOT NULL,
    country     NVARCHAR(50)    NOT NULL,
    notes       NVARCHAR(50)    NOT NULL,
    sid         INT             NOT NULL
);

-- ----------------------------------------------------------------
-- film
-- ----------------------------------------------------------------
CREATE TABLE dbo.film (
    film_id              INT             NOT NULL,
    title                NVARCHAR(255)   NOT NULL,
    description          NVARCHAR(MAX)   NULL,                   -- PostgreSQL text
    release_year         INT             NULL,
    language_id          SMALLINT        NOT NULL,
    original_language_id SMALLINT        NULL,
    rental_duration      SMALLINT        NOT NULL DEFAULT 3,
    rental_rate          DECIMAL(4,2)    NOT NULL DEFAULT 4.99,
    length               SMALLINT        NULL,
    replacement_cost     DECIMAL(5,2)    NOT NULL DEFAULT 19.99,
    rating               NVARCHAR(10)    NULL,                   -- PostgreSQL TEXT (originally mpaa_rating ENUM in full schema)
    last_update          DATETIME2       NOT NULL DEFAULT GETDATE(),
    special_features     NVARCHAR(MAX)   NULL,                   -- PostgreSQL text[] -> comma-separated NVARCHAR(MAX)
    fulltext             NVARCHAR(MAX)   NULL                    -- PostgreSQL tsvector -> NVARCHAR(MAX)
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
-- inventory
-- ----------------------------------------------------------------
CREATE TABLE dbo.inventory (
    inventory_id INT            NOT NULL,
    film_id      SMALLINT       NOT NULL,
    store_id     SMALLINT       NOT NULL,
    last_update  DATETIME2      NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- payment
-- ----------------------------------------------------------------
CREATE TABLE dbo.payment (
    payment_id   INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    staff_id     SMALLINT       NOT NULL,
    rental_id    INT            NOT NULL,
    amount       DECIMAL(5,2)   NOT NULL,
    payment_date DATETIME2      NOT NULL
);

-- ----------------------------------------------------------------
-- rental
-- ----------------------------------------------------------------
CREATE TABLE dbo.rental (
    rental_id    INT            NOT NULL,
    rental_date  DATETIME2      NOT NULL,
    inventory_id INT            NOT NULL,
    customer_id  SMALLINT       NOT NULL,
    return_date  DATETIME2      NULL,
    staff_id     SMALLINT       NOT NULL,
    last_update  DATETIME2      NOT NULL DEFAULT GETDATE()
);

-- ----------------------------------------------------------------
-- staff
-- ----------------------------------------------------------------
CREATE TABLE dbo.staff (
    staff_id    INT             NOT NULL,
    first_name  NVARCHAR(45)    NOT NULL,
    last_name   NVARCHAR(45)    NOT NULL,
    address_id  SMALLINT        NOT NULL,
    email       NVARCHAR(50)    NULL,
    store_id    SMALLINT        NOT NULL,
    active      BIT             NOT NULL DEFAULT 1,     -- boolean DEFAULT true
    username    NVARCHAR(16)    NOT NULL,
    password    NVARCHAR(40)    NULL,
    last_update DATETIME2       NOT NULL DEFAULT GETDATE(),
    picture     VARBINARY(MAX)  NULL                    -- PostgreSQL bytea -> VARBINARY(MAX)
);

-- ----------------------------------------------------------------
-- store
-- ----------------------------------------------------------------
CREATE TABLE dbo.store (
    store_id         INT         NOT NULL,
    manager_staff_id SMALLINT    NOT NULL,
    address_id       SMALLINT    NOT NULL,
    last_update      DATETIME2   NOT NULL DEFAULT GETDATE()
);

GO
