-- Runs once on first start of an empty database volume.
-- The user and database come from POSTGRES_USER / POSTGRES_DB in .env.

CREATE TYPE status_enum AS ENUM ('idle', 'pickup', 'enroute');
CREATE TABLE customers (
  id BIGSERIAL PRIMARY KEY,
  customer_id uuid UNIQUE,
  name VARCHAR(255) NOT NULL,
  active BOOLEAN,
  location VARCHAR(5) NOT NULL,
  destination VARCHAR(5) NOT NULL,
  driver_id uuid UNIQUE
);

CREATE TABLE drivers (
  id BIGSERIAL PRIMARY KEY,
  driver_id uuid UNIQUE,
  name VARCHAR(255) NOT NULL,
  status status_enum NOT NULL,
  location VARCHAR(5) NOT NULL,
  path TEXT,
  path_index INTEGER,
  customer_id uuid UNIQUE,
  customer_name VARCHAR(255)
);
