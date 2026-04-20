# Design Document:

Geological Sample Tracking Database

By Grigol Rekhviashvili

Video overview: https://youtu.be/UwhW2AtFDm4

## Scope

The database designed for this project is a specialized Geological Sample Management System. Its primary objective is to solve data fragmentation and integrity issues often encountered in large-scale mining operations, specifically tailored to the professional workflows observed at leading Georgian mining and exploration enterprises. In the industrial field of geology, tracking a sample from the precise moment of its extraction to its final chemical analysis in a laboratory is paramount for accurate resource estimation and production quality control.

Included in the database's scope are:
* Geologists, including basic identifying information and professional specialization
* Samples, including their type, sample_info, location, and the date they were collected
* Laboratory status, tracking whether a sample has reached the analytical lab
* Overtime records, capturing the extra labor hours of field personnel

Out of scope are elements like binary large objects (BLOBs) such as core tray photographs or raw geophysical log files. It is also not a replacement for a full-scale GIS system, though it provides the foundational data that such systems consume.

## Functional Requirements

This database will support the following workflows:
* Enforcing correct sample categorization through custom PostgreSQL ENUM types
* Facilitating clear relationships between technical personnel and samples through a junction table
* Providing real-time visibility into which samples are pending or have reached the lab
* Enabling management to identify workload distribution and overtime accumulation
* Maintaining data integrity through foreign key constraints and cascade rules

Note that the system does not support automated payroll calculations or GIS mapping in this iteration.

## Representation

In this project, I have implemented the database using PostgreSQL managed via pgAdmin 4. While SQLite is common for smaller tasks, I chose PostgreSQL because it better reflects a professional, real-world production environment. This transition allows the system to utilize industrial-grade features—such as custom ENUM types, advanced indexing, and strict data constraints—which are essential for maintaining data integrity in high-stakes mining and exploration sectors.

### Entities

The database includes the following entities:

#### Geologists

The `geologists` table includes:

* `id`, which specifies the unique ID for the geologist as a `SERIAL`. This column has the `PRIMARY KEY` constraint.
* `first_name`, which specifies the geologist's first name as `VARCHAR(50)`. This column has a `NOT NULL` constraint.
* `last_name`, which specifies the geologist's last name as `VARCHAR(50)`. This column has a `NOT NULL` constraint.
* `specialization`, which specifies the geologist's professional focus as `VARCHAR(100)`.

#### Samples

The `samples` table includes:

* `id`, which specifies the unique ID for the sample as a `SERIAL`. This column has the `PRIMARY KEY` constraint.
* `type`, which specifies the category of the sample using a custom `ENUM` type (`sample_type`). This column has a `NOT NULL` constraint.
* `sample_info`, which provides additional descriptive details as `VARCHAR(100)`.
* `location`, which specifies the extraction site as `VARCHAR(255)`. This column has a `NOT NULL` constraint.
* `sampling_date`, which specifies when the sample was collected as a `DATE`. The default value is `CURRENT_DATE`, and it has a `NOT NULL` constraint.
* `is_in_lab`, which indicates the laboratory status as a `BOOLEAN`. The default value is `FALSE`, and it has a `NOT NULL` constraint.

#### Sampling

The `sampling` table includes:

* `id`, which specifies the unique ID for the sampling record as a `SERIAL`. This column has the `PRIMARY KEY` constraint.
* `geologist_id`, which is the ID of the geologist who collected the sample. This column has a `FOREIGN KEY` constraint referencing the `id` in the `geologists` table with `ON DELETE CASCADE`.
* `sample_id`, which is the ID of the sample being collected. This column has a `FOREIGN KEY` constraint referencing the `id` in the `samples` table with `ON DELETE CASCADE`.

#### Overtime

The `overtime` table includes:

* `id`, which specifies the unique ID for the overtime record as a `SERIAL`. This column has the `PRIMARY KEY` constraint.
* `geologist_id`, which is the ID of the geologist associated with the overtime. This column has a `FOREIGN KEY` constraint referencing the `id` in the `geologists` table with `ON DELETE CASCADE`.
* `work_date`, which specifies the date of the overtime work as a `DATE`. This column has a `NOT NULL` constraint.
* `hours`, which specifies the number of hours worked as `DECIMAL(4,2)`. This column includes a `CHECK` constraint to ensure hours are greater than 0 and less than or equal to 24.

### Relationships

![Geological Database ERD](diagram.png)

The relationships are defined as follows:
* Geologists and Samples: These entities share a many-to-many relationship managed through the `sampling` junction table. While the schema supports team-based collaboration, current data entries follow a one-to-many pattern for simplicity.
* Geologists and Overtime: This is a one-to-many relationship, as a single professional will likely accumulate multiple overtime entries over a monthly shift cycle.

## Optimizations

To ensure performance, I have implemented the following PostgreSQL optimizations:
* Composite Search Index: Created on (type, location, sampling_date) to speed up common search filters used by exploration teams.
* Partial Indexing: An index on samples where is_in_lab is FALSE, making queries for pending samples extremely fast by ignoring processed data.
* Database Views: A view for laboratory personnel that abstracts the filtering logic for their daily work list.

## Limitations

* Location data is currently stored as a string rather than proper geospatial coordinates.
* The system tracks labor hours but does not yet calculate payroll or hazard pay rates.
* There is no history table to track the exact timestamp of status changes.
