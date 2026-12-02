CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    logo_filename VARCHAR(255) NOT NULL
);


-- ========================================
-- Insert sample data: Organizations
-- ========================================


INSERT INTO organizations (name, description, contact_email, logo_filename)
VALUES
('BrightFuture Builders', 
'A nonprofit focused on improving community infrastructure through sustainable construction projects.',
'info@brightfuturebuilders.org',
'brightfuture-logo.png'),
('GreenHarvest Growers', 
'An urban farming collective promoting food sustainability and education in local neighborhoods.',
'contact@greenharvest.org',
'greenharvest-logo.png'),
('UnityServe Volunteers', 
'A volunteer coordination group supporting local charities and service initiatives.', 
'hello@unityserve.org',
'unityserve-logo.png');

-- ========================================
-- Create table projects
-- ========================================

CREATE TABLE projects (
	project_id SERIAL PRIMARY KEY,
	organization_id INTEGER REFERENCES organizations(organization_id),
	title VARCHAR(225) NOT NULL,
	description TEXT,
	location VARCHAR(255),
	date DATE
);

-- ========================================
-- Insert sample data: Projects
-- ========================================

INSERT INTO projects (organization_id, title, description, location, date)
VALUES
(2, 'Community Garden Planting', 'Planting fall vegetables and herbs in the raised beds.', 'GreenHarvest Community Center', '2026-11-07'),
(2, 'Composting Workshop', 'Teaching local residents home composting techniques.', 'GreenHarvest Urban Farm', '2026-11-12'),
(2, 'Community Tree Planting', 'Planting native shade trees along neighborhood streets and walking paths.', 'GreenHarvest Community Center', '2026-11-15'),
(2, 'Senior Center Garden Beds', 'Building accessible raised garden beds and planting flowers at a local senior living facility.', 'GreenHarvest Community Center', '2026-11-18'),
(2, 'Neighborhood Recycling Drive', 'Setting up a collection point and sorting recycable materials and electronic waste.', 'GreenHarvest Dump Facility', '2026-11-22'),
(1, 'Foundation Framing', 'Assisting constructions leads with framing exterior walls for a community build.', 'BrightFuture Job Site', '2026-11-10'),
(1, 'Safety Workshop', 'A workshop teaching basic tool safetly and home repair skills.', 'BrightFuture Hardware Supply', '2026-11-07'),
(1, 'Tool Maintenance Day', 'Cleaning, sharpening, and repairing donated hand tools and power tools for future community builds.', 'BrightFuture Service Center', '2026-11-17'),
(1, 'Parks Restroom Renovation', 'Minor carpentry repairs, sanding, and repainting wooden fixtures at the community park.', 'BrightFuture Community Park', '2026-11-21'),
(1, 'Food Pantry Construction', 'Building, and painting of multiple shelving that is to be used by the food pantry to stock and store bulk food donations.', 'BrightFuture Food Pantry', '2026-11-26'),
(3, 'Youth Mentorship Kickoff', 'Welcome event for mentors and local high school students.', 'UnityServe Community Hall', '2026-11-08'),
(3, 'Library Beautification', 'Painting murals and reading rooms inside the local underfunded public library.', 'UnityServe Library', '2026-11-16'),
(3, 'Backpack Drive', 'Organizing and packing school supplies and backpacks for children ahead of the school year.', 'UnityServe Community Hall', '2026-11-18'),
(3, 'After-School Tutoring Preparation', 'Organizing desks, computers, and learning supplies for a new youth after-school tutoring center.', 'UnityServe Tutoring Center', '2026-11-24'),
(3, 'Coat Drive', 'Collecting, sorting, and distributing winter coats and blankets before freezing weather hits.', 'UnityServe Community Hall', '2026-11-28');

-- ========================================
-- Verify Inserted sample data: Projects
-- ========================================

SELECT
	projects.project_id,
	projects.title,
	projects.description,
	projects.location,
	projects.date,
	organizations.name AS organization_name
FROM projects
JOIN organizations ON projects.organization_id = organizations.organization_id
ORDER BY projects.project_id;

-- ========================================
-- Create table categories and junction table
-- ========================================

CREATE TABLE categories (
	category_id SERIAL PRIMARY KEY,
	name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE project_categories (
	project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
	category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
	PRIMARY KEY (project_id, category_id)
);

-- ========================================
-- Insert sample data: Categories
-- ========================================

INSERT INTO categories (name)
VALUES
('Environmental'),
('Educational'),
('Community Service'),
('Health and Wellness');

-- ===================================================
-- Insert sample linking data: Projects and Categories
-- ===================================================

INSERT INTO project_categories (project_id, category_id) VALUES 
    -- Environmental Projects
    (1, 1),
    (2, 1),
    (3, 1),
    (4, 1),
    (5, 1),
    
    -- Educational Projects
    (7, 2),
    (11, 2),
    (12, 2),
    (13, 2),
    (14, 2),
    
    -- Community Service Projects (including multi-category overlaps)
    (4, 3),  -- Senior Center Garden Beds (Environmental + Community Service)
    (6, 3),
    (8, 3),
    (9, 3),
    (10, 3),
    (11, 3), -- Youth Mentorship (Educational + Community Service)
    (12, 3), -- Library Beautification (Educational + Community Service)
    (13, 3), -- Backpack Drive (Educational + Community Service)
    (15, 3);

-- ========================================
-- Verify Inserted sample data: Categories
-- ========================================

SELECT p.project_id, p.title AS project_title, c.name AS category_name 
FROM projects p
JOIN project_categories pc ON p.project_id = pc.project_id
JOIN categories c ON pc.category_id = c.category_id
ORDER BY p.project_id;


-- ========================================
-- Create Table Roles
-- ========================================

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    role_description TEXT
);

-- ========================================
-- Insert Role Data
-- ========================================

INSERT INTO roles (role_name, role_description) VALUES 
    ('user', 'Standard user with basic access'),
    ('admin', 'Administrator with full system access');

-- Verify the data was inserted
SELECT * FROM roles;


-- ========================================
-- Create Table Users
-- ========================================

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role_id INTEGER REFERENCES roles(role_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- Insert Test User Data
-- ========================================

INSERT INTO users (name, email, password_hash, role_id) 
VALUES ('testuser', 'test@example.com', 'placeholder_hash', 1);

-- Join users and roles to see complete information
SELECT u.user_id, u.name, u.email, r.role_name, r.role_description
FROM users u
JOIN roles r ON u.role_id = r.role_id;

-- Delete the test user
DELETE FROM users WHERE email = 'test@example.com';

-- ========================================
-- Create Table Volunteers
-- ========================================

CREATE TABLE user_project (
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, project_id)
);