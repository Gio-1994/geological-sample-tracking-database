-- Represents the geologists working in the company
CREATE TABLE geologists (
id SERIAL,
first_name VARCHAR(50)NOT NULL,
last_name VARCHAR(50)NOT NULL,
specialization VARCHAR(100),
PRIMARY KEY(id)
);

-- Defines specific types of geological samples
CREATE TYPE sample_type AS ENUM('grab_sample', 'sludge_sample', 'core_sample');

-- Stores data for geological samples
CREATE TABLE samples (
id serial,
type sample_type NOT NULL,
sample_info VARCHAR(100),
location VARCHAR(255) NOT NULL,
sampling_date DATE NOT NULL DEFAULT CURRENT_DATE,
is_in_lab BOOLEAN NOT NULL DEFAULT FALSE,
PRIMARY KEY(id)
);

-- Links geologists to the specific samples they collected
CREATE TABLE sampling (
id serial,
geologist_id INT,
sample_id INT,
PRIMARY KEY(id),
FOREIGN KEY(geologist_id) REFERENCES geologists(id) ON DELETE CASCADE,
FOREIGN KEY(sample_id) REFERENCES samples(id) ON DELETE CASCADE
);

-- Tracks overtime hours worked by geologists
CREATE TABLE overtime (
id SERIAL,
geologist_id INT,
work_date DATE NOT NULL,
hours DECIMAL(4,2) CHECK (hours > 0 AND hours <= 24),
PRIMARY KEY(id),
FOREIGN KEY(geologist_id) REFERENCES geologists(id) ON DELETE CASCADE
);

-- Displays samples that have not been delivered to the laboratory yet
CREATE VIEW samples_not_in_lab AS
SELECT id, sample_info FROM samples
WHERE is_in_lab=FALSE;

--Indexes to optimize search performance across common queries
CREATE INDEX samples_search_index ON samples (type, location, sampling_date);
CREATE INDEX geologists_full_name_index ON geologists (first_name, last_name);
CREATE INDEX sampling_geologist_id_index ON sampling (geologist_id);
CREATE INDEX sampling_sample_id_index ON sampling (sample_id);
CREATE INDEX overtime_geologist_id_index ON overtime (geologist_id);

-- Partial index to speed up finding samples not yet submitted to the lab
CREATE INDEX samples_not_in_lab_index ON samples (id)
WHERE is_in_lab=FALSE;

