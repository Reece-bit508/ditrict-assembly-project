
-- 1. Electoral Areas Table
CREATE TABLE electoral_areas (
    area_id SERIAL PRIMARY KEY,
    area_name VARCHAR(100) NOT NULL UNIQUE,
    community_town VARCHAR(100) NOT NULL
);

-- 2. Residents Table
CREATE TABLE residents (
    resident_id SERIAL PRIMARY KEY,
    ghana_card_number VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    phone_number VARCHAR(15),
    resident_type VARCHAR(20) CHECK (resident_type IN ('Native', 'Settler', 'Temporary')),
    employment_status VARCHAR(20) CHECK (employment_status IN ('Employed', 'Self-Employed', 'Unemployed', 'Student', 'Retired')),
    area_id INT REFERENCES electoral_areas(area_id),
    house_number VARCHAR(50),
    registration_status VARCHAR(20) DEFAULT 'Active' CHECK (registration_status IN ('Active', 'Relocated', 'Deceased')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);