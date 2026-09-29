import sqlite3
from pathlib import Path

SCHEMA = (Path(__file__).parents[2] / "schema.sql").read_text()

def run(sql):
    conn = sqlite3.connect(":memory:")
    conn.executescript(SCHEMA)
    conn.executescript("""
        INSERT INTO tickets (id,title,status,priority,created_by) VALUES 
        (1,'A','open','high',1),(2,'B','open','medium',1),(3,'C','open','high',2);
    """)
    return conn.execute(sql).fetchall()

def test_window_solution():
    sql = (Path(__file__).parent / "solution.sql").read_text()
    rows = run(sql)
    assert len(rows) >= 3
