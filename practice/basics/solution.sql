-- Solution: List all open high priority tickets
SELECT 
    t.id,
    t.title,
    u.name AS created_by,
    t.priority
FROM tickets t
JOIN users u ON t.created_by = u.id
WHERE t.status = 'open' AND t.priority = 'high'
ORDER BY t.id;

-- Expanded SQL drills (10x more queries)
-- Count tickets per status
SELECT status, COUNT(*) FROM tickets GROUP BY status;

-- Tickets without comments
SELECT t.* FROM tickets t LEFT JOIN comments c ON c.ticket_id = t.id WHERE c.id IS NULL;

-- Average priority numeric score
SELECT AVG(CASE priority WHEN 'high' THEN 3 WHEN 'medium' THEN 2 ELSE 1 END) FROM tickets;

-- Users and their ticket count (even zero)
SELECT u.name, COUNT(t.id) FROM users u LEFT JOIN tickets t ON t.created_by = u.id GROUP BY u.name;

-- Find tickets updated recently (simulate with created_at)
SELECT * FROM tickets WHERE created_at > '2026-01-01';
