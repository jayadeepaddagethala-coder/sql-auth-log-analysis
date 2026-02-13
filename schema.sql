DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS auth_events;

CREATE TABLE users (
  user_id INTEGER PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  role TEXT,
  created_at TEXT
);

CREATE TABLE auth_events (
  event_id INTEGER PRIMARY KEY,
  user_id INTEGER,
  ip_address TEXT NOT NULL,
  event_type TEXT NOT NULL,
  reason TEXT,
  event_time TEXT NOT NULL,
  FOREIGN KEY(user_id) REFERENCES users(user_id)
);

CREATE INDEX idx_auth_time ON auth_events(event_time);
CREATE INDEX idx_auth_ip ON auth_events(ip_address);
CREATE INDEX idx_auth_user ON auth_events(user_id);
