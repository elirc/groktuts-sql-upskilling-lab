-- TODO: Rank tickets per status using ROW_NUMBER()
SELECT 
    id, title, status, priority
    -- , ROW_NUMBER() OVER (...)
FROM tickets;
