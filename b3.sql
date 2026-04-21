SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(status = 'CANCELLED') AS cancelled_bookings
FROM bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(status = 'CANCELLED') > 5;