.headers on
.mode column

SELECT u.username, COUNT(*) AS failed_count
FROM auth_events a
JOIN users u ON a.user_id = u.user_id
WHERE a.event_type = 'login_failed'
GROUP BY u.username
ORDER BY failed_count DESC;

SELECT ip_address, COUNT(*) AS failed_attempts
FROM auth_events
WHERE event_type = 'login_failed'
GROUP BY ip_address
HAVING COUNT(*) >= 3
ORDER BY failed_attempts DESC;

SELECT u.username,
       f.ip_address,
       f.event_time AS failed_at,
       s.event_time AS success_at
FROM auth_events f
JOIN auth_events s
  ON f.user_id = s.user_id
 AND f.ip_address = s.ip_address
JOIN users u ON u.user_id = f.user_id
WHERE f.event_type = 'login_failed'
  AND s.event_type = 'login_success'
  AND s.event_time > f.event_time
  AND (strftime('%s', s.event_time) - strftime('%s', f.event_time)) <= 600
ORDER BY f.event_time;
