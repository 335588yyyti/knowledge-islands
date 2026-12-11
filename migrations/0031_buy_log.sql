-- 購買紀錄（老師退貨時退當時實際付的錢）
CREATE TABLE buy_log (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  ts         TEXT NOT NULL,
  class_code TEXT NOT NULL,
  seat       INTEGER NOT NULL,
  item       TEXT NOT NULL,
  price      INTEGER NOT NULL
);
CREATE INDEX buy_log_seat ON buy_log(class_code, seat, id);
