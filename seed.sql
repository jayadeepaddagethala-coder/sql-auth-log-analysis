INSERT INTO users (user_id, username, role, created_at) VALUES
(1, 'jay', 'analyst', '2026-01-01 09:00:00'),
(2, 'admin', 'admin', '2026-01-01 09:00:00'),
(3, 'guest', 'viewer', '2026-01-02 08:00:00');

INSERT INTO auth_events (user_id, ip_address, event_type, reason, event_time) VALUES
(1, '10.0.0.9',  'login_success', NULL,                 '2026-02-01 09:10:01'),
(2, '10.0.0.8',  'login_failed',  'wrong_password',     '2026-02-01 09:12:44'),
(2, '10.0.0.8',  'login_failed',  'wrong_password',     '2026-02-01 09:13:12'),
(2, '10.0.0.8',  'login_failed',  'wrong_password',     '2026-02-01 09:14:01'),
(3, '10.0.0.23', 'login_failed',  'account_locked',     '2026-02-02 10:05:20'),
(1, '10.0.0.9',  'login_failed',  'wrong_password',     '2026-02-03 11:42:11'),
(1, '10.0.0.9',  'login_success', NULL,                 '2026-02-03 11:45:09'),
(2, '185.11.22.7','login_failed', 'unknown_user',       '2026-02-04 02:18:33'),
(2, '185.11.22.7','login_failed', 'unknown_user',       '2026-02-04 02:19:03');
