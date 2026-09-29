SELECT id, title, priority 
FROM tickets 
WHERE status = 'open' 
ORDER BY priority DESC, created_at 
LIMIT 10;
