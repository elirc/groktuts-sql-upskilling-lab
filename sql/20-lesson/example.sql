-- Daily ticket creation counts
SELECT 
    date_trunc('day', created_at) as day,
    COUNT(*) as tickets_created
FROM tickets
GROUP BY 1
ORDER BY 1;
