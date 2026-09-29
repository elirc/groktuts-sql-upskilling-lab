-- Example index
CREATE INDEX idx_tickets_status_priority ON tickets(status, priority);

EXPLAIN ANALYZE 
SELECT * FROM tickets WHERE status = 'open' AND priority = 'high';
