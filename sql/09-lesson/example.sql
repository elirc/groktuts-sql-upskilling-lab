-- Using EXISTS (often more efficient)
SELECT * FROM users u
WHERE EXISTS (
    SELECT 1 FROM tickets t 
    WHERE t.created_by = u.id AND t.status = 'open'
);
