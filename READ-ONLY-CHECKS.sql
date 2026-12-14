-- SAFE, READ-ONLY D1 INSPECTION ONLY. These statements do not modify data.
SELECT name, type, sql
FROM sqlite_master
WHERE type IN ('table', 'index')
  AND name NOT LIKE 'sqlite_%'
ORDER BY type, name;

PRAGMA table_info(cw_events);
PRAGMA table_info(cw_announcements);
PRAGMA table_info(cw_media);
PRAGMA table_info(cw_settings);
PRAGMA table_info(cw_verses);
PRAGMA table_info(cw_prayer_requests);
PRAGMA table_info(cw_members);
PRAGMA table_info(cw_admin_sessions);
