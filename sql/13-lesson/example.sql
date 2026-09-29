-- Full text search
ALTER TABLE tickets ADD COLUMN search tsvector 
    GENERATED ALWAYS AS (to_tsvector('english', title)) STORED;

CREATE INDEX idx_tickets_search ON tickets USING GIN(search);

SELECT * FROM tickets 
WHERE search @@ websearch_to_tsquery('login broken');
