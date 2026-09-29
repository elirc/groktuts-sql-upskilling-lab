SELECT 
    id,
    created_at,
    SUM(amount) OVER (ORDER BY created_at) as running_total,
    LAG(amount) OVER (ORDER BY created_at) as prev_amount
FROM transactions
ORDER BY created_at;
