-- 1. List all open high priority tickets with user name
SELECT 
    -- TODO
FROM tickets t
JOIN users u ON t.created_by = u.id;
