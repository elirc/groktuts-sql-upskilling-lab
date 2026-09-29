-- Window functions example: rank tickets by priority within status
SELECT 
    id,
    title,
    status,
    priority,
    ROW_NUMBER() OVER (PARTITION BY status ORDER BY 
        CASE priority WHEN 'high' THEN 1 WHEN 'medium' THEN 2 ELSE 3 END) as rn
FROM tickets;
