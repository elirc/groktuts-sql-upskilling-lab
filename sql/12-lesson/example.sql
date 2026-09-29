CREATE TABLE events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    metadata JSONB,
    tags TEXT[]
);

-- Query JSONB
SELECT * FROM events WHERE metadata @> '{"priority": "high"}';
