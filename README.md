# bookstore-sql-analytics
Bookstore SQL Analytics
A compact SQL project: relational schema, seed data, and analytical queries for an online bookstore. Built for SQLite, portable to PostgreSQL/MySQL with minor changes.

Concepts covered
Normalized schema with PK/FK, CHECK constraints, indexes
Joins (inner/left), aggregation, HAVING
CTEs and window functions (RANK, ROW_NUMBER, running totals)
Views
Structure
sql/01_schema.sql   tables, constraints, indexes
sql/02_seed.sql     sample data
sql/03_queries.sql  7 analytical queries
sql/04_views.sql    reusable views
run.sh              builds the DB and runs queries
Run
./run.sh
Requires sqlite3.

Queries
Revenue by genre
Monthly revenue with running total
Customer ranking by lifetime spend
Best-selling book per genre
Repeat customers
Unsold books
Cancellation rate
