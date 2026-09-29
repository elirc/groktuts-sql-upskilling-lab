-- Self join example for ticket threads or parent/child
SELECT parent.title as parent_title, child.title
FROM tickets parent
JOIN tickets child ON child.parent_id = parent.id;
