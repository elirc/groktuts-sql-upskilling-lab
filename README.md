# sql-upskilling-lab

Master **SQL and PostgreSQL** from beginner to junior/mid level.

Focus on writing correct, efficient, and readable queries. Heavy emphasis on practice with real schemas (support tickets, finance, habits, events).

## Setup

```bash
# Option A: Use SQLite for most exercises (portable)
pip install -r requirements.txt

# Run tests
python -m pytest practice/ -q

# Option B: Use real PostgreSQL (recommended for advanced lessons)
# See postgres/ folder or docker-compose.yml (optional)
```

## Structure
- `sql/` — 18 lessons with explanations + example queries
- `practice/` — starter queries + verified solutions + automated tests
- `projects/` — Analytics dashboard schema + exercises

## Topics
- SELECT, WHERE, ORDER, LIMIT
- JOINs (inner, left, full)
- Aggregations + GROUP BY + HAVING
- Subqueries & CTEs
- Window functions (ROW_NUMBER, RANK, LAG, etc.)
- Postgres specifics: JSON, arrays, full-text, indexes
- Transactions, isolation, locking
- Performance basics (EXPLAIN, indexes)

## Final Project
Build reporting queries for a multi-tenant event ticketing system.

## How to Study
1. Read lesson
2. Write the queries yourself in `practice/.../starter.sql`
3. Run verification tests
4. Study `solution.sql`
5. Extend with your own "what if" scenarios

This lab pairs extremely well with the Python and .NET labs.
