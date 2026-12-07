-- 單元參考資料（例如戶外教育行前須知全文），學生答題時可以查證；只有登入的學生讀得到
CREATE TABLE unit_docs (
  prefix TEXT PRIMARY KEY,
  title  TEXT NOT NULL DEFAULT '',
  body   TEXT NOT NULL DEFAULT ''
);
