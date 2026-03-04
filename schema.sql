-- Database Schema for Bird Migration Tracker
-- Normalized to 3NF to ensure data integrity

CREATE TABLE Species (
    species_id SERIAL PRIMARY KEY,
    common_name VARCHAR(100) NOT NULL,
    scientific_name VARCHAR(100) UNIQUE,
    conservation_status VARCHAR(50)
);

CREATE TABLE Regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    climate_type VARCHAR(50)
);

CREATE TABLE Migration_Observations (
    observation_id SERIAL PRIMARY KEY,
    species_id INT REFERENCES Species(species_id),
    region_id INT REFERENCES Regions(region_id),
    observation_date DATE DEFAULT CURRENT_DATE,
    flock_size INT,
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);