# HealthFit Patient and Fitness Tracker Database

A relational database built in PostgreSQL 17 that connects patient medical records with fitness tracker data for a health technology company. The company's data lived in disconnected CSV files, creating data silos and making analysis slow and unreliable. This project designs a normalized schema, loads the data, and answers business questions with optimized SQL.

## Key Results

- Designed a normalized schema (5 tables) that removed repeating groups such as multiple allergies and tracker colors stored in single fields
- Wrote analysis queries joining patient and product data, such as identifying the most common tracker brands worn by patients and flagging patients using devices rated below 3.5 stars
- Improved query run times by adding targeted indexes and verified the gains with EXPLAIN ANALYZE before and after

## Tools

PostgreSQL 17, pgAdmin, SQL (DDL, DML, indexing, EXPLAIN ANALYZE)

## Database Design

The schema normalizes two source CSV files into five related tables:

| Table | Purpose | Keys |
|---|---|---|
| medical_records | Patient demographics, conditions, medications, appointments | PK patient_id, FK tracker_id |
| patient_allergies | One row per patient allergy | Composite PK (patient_id, allergy) |
| fitness_trackers | Device specs, pricing, ratings, reviews | PK tracker_id |
| tracker | Master list of tracker models | PK tracker_id |
| tracker_colors | One row per available color per model | Composite PK (tracker_id, color) |

Splitting allergies and colors into their own tables eliminates repeated values inside single columns, keeps updates consistent, and lets each fact live in exactly one place.

*(Add your ER diagram image here: `![ER Diagram](er_diagram.png)`)*

## Repository Contents

- `sql/01_create_tables.sql` creates the database and tables
- `sql/02_import_data.sql` loads the source CSV files
- `sql/03_analysis_queries.sql` three business questions answered with SQL
- `sql/04_optimization.sql` indexes and EXPLAIN ANALYZE comparisons

## Business Questions Answered

1. Which device brands have the highest average customer ratings?
2. Which tracker models are most commonly worn by patients?
3. Which patients are using low rated devices (below 3.5) and may benefit from an upgrade recommendation?

## Query Optimization

Each analysis query was profiled with EXPLAIN ANALYZE, then re run after adding a supporting index:

| Query | Index Added | Result |
|---|---|---|
| Average rating by brand | idx_fitness_brand_rating on (brand_name, rating) | Faster aggregation *(add your before/after ms)* |
| Most common tracker among patients | idx_medical_records_tracker_id on (tracker_id) | Faster join *(add your before/after ms)* |
| Patients with low rated devices | idx_fitness_tracker_id_rating on (tracker_id, rating) | Faster filtered join *(add your before/after ms)* |

## Privacy and Security Considerations

Because the data includes patient health information, the design calls for role based access control (only admins can alter schemas), encryption of sensitive columns, avoiding sensitive data as keys, regular backups, and periodic access audits.

## Data

The source data consisted of two CSV files (fitness tracker product data and synthetic patient medical records) provided for training purposes. The raw data files are not included in this repository.

## What I Would Do Next

- Move raw pricing and battery life text fields into typed numeric columns for easier analysis
- Add CHECK constraints on rating ranges and appointment dates
- Build a reporting view that joins patient conditions with tracker activity metrics
