# Bookstore SQL Analytics

A compact SQL project: relational schema, seed data, and analytical queries for an online bookstore. Built for SQLite, portable to PostgreSQL/MySQL with minor changes.

## Concepts covered
- Normalized schema with PK/FK, `CHECK` constraints, indexes
- Joins (inner/left), aggregation, `HAVING`
- CTEs and window functions (`RANK`, `ROW_NUMBER`, running totals)
- Views

## Structure
```
sql/01_schema.sql   tables, constraints, indexes
sql/02_seed.sql     sample data
sql/03_queries.sql  7 analytical queries
sql/04_views.sql    reusable views
run.sh              builds the DB and runs queries
```

## Run
```bash
./run.sh
```
Requires `sqlite3`.

## Queries
1. Revenue by genre
2. Monthly revenue with running total
3. Customer ranking by lifetime spend
4. Best-selling book per genre
5. Repeat customers
6. Unsold books
7. Cancellation rate
