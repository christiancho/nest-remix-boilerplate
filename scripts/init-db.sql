-- Initialize the monorepo database
-- This script runs when the PostgreSQL container starts for the first time

-- Create extensions if they don't exist
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Create a sample user table (this will be managed by TypeORM migrations)
-- But we can create some initial data here if needed

-- Create a function to generate UUIDs
CREATE OR REPLACE FUNCTION generate_uuid() RETURNS uuid AS $$
BEGIN
    RETURN uuid_generate_v4();
END;
$$ LANGUAGE plpgsql;

-- Grant necessary permissions
GRANT ALL PRIVILEGES ON DATABASE monorepo_db TO postgres;

-- Log successful initialization
DO $$
BEGIN
    RAISE NOTICE 'Monorepo database initialized successfully!';
END $$;
