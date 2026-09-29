WITH latest_comments AS (
    SELECT ticket_id, MAX(created_at) as max_created
    FROM comments
    GROUP BY ticket_id
)
SELECT t.id, t.title, c.body
FROM tickets t
LEFT JOIN latest_comments lc ON t.id = lc.ticket_id
LEFT JOIN comments c ON c.ticket_id = lc.ticket_id AND c.created_at = lc.max_created
WHERE t.status = 'open';
