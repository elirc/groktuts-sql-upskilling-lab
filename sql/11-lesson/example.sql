BEGIN;

UPDATE tickets SET status = 'in_progress' WHERE id = 101;
INSERT INTO comments (ticket_id, body) VALUES (101, 'Started working on it');

COMMIT;
