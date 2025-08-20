CREATE DATABASE app;
CREATE USER prod_user WITH PASSWORD '1234';
GRANT ALL PRIVILEGES ON DATABASE app TO prod_user;
-- Connect to the database to set schema permissions
\c app;

-- Grant privileges on the public schema
GRANT ALL PRIVILEGES ON SCHEMA public TO prod_user;

-- Make the user the owner of the public schema
ALTER SCHEMA public OWNER TO prod_user;