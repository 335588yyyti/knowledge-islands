-- 「願望成真」徽章：補發給已經實現的願望（之後老師或 Claude 標「實現了」時當下直接發）
INSERT OR IGNORE INTO badges (class_code, seat, badge, day)
  SELECT class_code, seat, 'wish1', substr(ts, 1, 10) FROM wishes WHERE status = 'done';
