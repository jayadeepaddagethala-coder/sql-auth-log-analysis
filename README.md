# SQL Authentication Log Analysis

This is my beginner SQL project for analyzing login activity.
Goal was simple: create a small auth log database and write practical queries that can spot suspicious patterns.

## What it includes
- `schema.sql` → users + auth events tables
- `seed.sql` → sample records
- `queries.sql` → analysis queries

## Queries I wrote
- Failed login attempts by user
- IPs with repeated failed attempts
- Basic fail → success pattern check in a short time window

## Tech
- SQL
- SQLite

## Run
```bash
cd sql-auth-log-analysis
sqlite3 auth_logs.db < schema.sql
sqlite3 auth_logs.db < seed.sql
sqlite3 auth_logs.db < queries.sql
```

## Why this project matters
I wanted to practice:
- table design basics
- joins + grouping + HAVING
- converting security questions into SQL queries

## Limitations (real beginner level)
- thresholds are hardcoded
- no geolocation or threat intel
- no dashboard/visualization yet
- not designed for huge datasets

## Next steps
- parameterized thresholds
- rolling time-window detection
- migration to PostgreSQL for scale
