INSERT INTO users (email, name) 
VALUES ('new@example.com', 'Alex')
ON CONFLICT (email) DO UPDATE SET name = EXCLUDED.name;
