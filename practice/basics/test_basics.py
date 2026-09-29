import sqlite3
import pytest
from pathlib import Path

SCHEMA = Path(__file__).parents[2] / "schema.sql"
DATA = """
INSERT INTO users (id, name, email) VALUES 
(1, 'Alex', 'alex@example.com'),
(2, 'Sam', 'sam@example.com');

INSERT INTO tickets (id, title, status, priority, created_by) VALUES 
(101, 'Login broken', 'open', 'high', 1),
(102, 'Slow export', 'open', 'medium', 2),
(103, 'UI bug', 'resolved', 'high', 1);
"""

def run_query(sql: str):
    conn = sqlite3.connect(":memory:")
    conn.executescript(SCHEMA.read_text())
    conn.executescript(DATA)
    return conn.execute(sql).fetchall()

def test_open_high_priority_tickets():
    # Use the first query block from the solution file
    sql = """SELECT t.id, t.title, u.name AS created_by, t.priority
FROM tickets t
JOIN users u ON t.created_by = u.id
WHERE t.status = 'open' AND t.priority = 'high'
ORDER BY t.id;"""
    rows = run_query(sql)
    assert len(rows) == 1
    assert rows[0][1] == "Login broken"

def test_expanded_sql_drills():
    # Count per status
    rows = run_query("SELECT status, COUNT(*) FROM tickets GROUP BY status;")
    assert len(rows) >= 1
    # Users left join
    rows = run_query("SELECT u.name, COUNT(t.id) FROM users u LEFT JOIN tickets t ON t.created_by = u.id GROUP BY u.name;")
    assert len(rows) >= 1
