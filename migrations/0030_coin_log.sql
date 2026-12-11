-- 老師增減金幣的紀錄；學生下次登入會收到通知（seen = 0 還沒看過）
CREATE TABLE coin_log (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  ts         TEXT NOT NULL,
  class_code TEXT NOT NULL,
  seat       INTEGER NOT NULL,
  amount     INTEGER NOT NULL,
  reason     TEXT NOT NULL DEFAULT '',
  seen       INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX coin_log_seat ON coin_log(class_code, seat, seen);
CREATE INDEX coin_log_class ON coin_log(class_code, id);
