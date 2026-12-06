-- SECTION 1: Create the database and categories table
-- Run this section, then take Screenshot 1.

CREATE DATABASE IF NOT EXISTS campus_events_db;
USE campus_events_db;

CREATE TABLE IF NOT EXISTS categories (
    category_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    PRIMARY KEY (category_id)
) ENGINE=InnoDB;


-- SECTION 2: Add and show at least 3 categories
-- Run this section, then take Screenshot 2.

INSERT INTO categories (name)
VALUES
    ('Academic'),
    ('Arts & Culture'),
    ('Sports');

SELECT * FROM categories
ORDER BY category_id;


-- SECTION 3: Create the events table and show its structure
-- Run this section, then take Screenshot 3.

CREATE TABLE IF NOT EXISTS events (
    event_id INT NOT NULL AUTO_INCREMENT,
    event_name VARCHAR(150) NOT NULL,
    event_date DATE NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (event_id),
    CONSTRAINT fk_events_categories
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
) ENGINE=InnoDB;

SHOW CREATE TABLE events;


-- SECTION 4: Add and show the first 5 events
-- Run this section, then take Screenshot 4.

INSERT INTO events (event_name, event_date, category_id)
SELECT 'CS Club Project Showcase', '2026-12-10', category_id
FROM categories
WHERE name = 'Academic'
UNION ALL
SELECT 'Campus Winter Concert', '2026-12-12', category_id
FROM categories
WHERE name = 'Arts & Culture'
UNION ALL
SELECT 'Falcons Basketball Game', '2026-12-14', category_id
FROM categories
WHERE name = 'Sports'
UNION ALL
SELECT 'Spring Career Fair', '2027-01-20', category_id
FROM categories
WHERE name = 'Academic'
UNION ALL
SELECT 'International Film Night', '2027-01-22', category_id
FROM categories
WHERE name = 'Arts & Culture';

SELECT * FROM events
ORDER BY event_id;


-- SECTION 5: Join events to categories
-- Run this section, then take Screenshot 5.
-- The result includes the category name, not just its ID.

SELECT
    e.event_id,
    e.event_name,
    e.event_date,
    c.name AS category_name
FROM events AS e
JOIN categories AS c
    ON e.category_id = c.category_id
ORDER BY e.event_date, e.event_id;


-- SECTION 6: Run ONLY after the React page shows the original 5 events.
-- This adds the new event for the full-stack change test.
-- Then rerun the JOIN above and take Screenshot 11.

INSERT INTO events (event_name, event_date, category_id)
SELECT 'Spring Coding Workshop', '2027-02-05', category_id
FROM categories
WHERE name = 'Academic';