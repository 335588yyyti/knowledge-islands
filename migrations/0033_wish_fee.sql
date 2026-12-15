-- 許願池新規則：許願金、集氣兩週期限、實現時自動購買、集氣一人一週一次
ALTER TABLE wishes ADD COLUMN fee INTEGER NOT NULL DEFAULT 0;          -- 許願時付的許願金
ALTER TABLE wishes ADD COLUMN public_day TEXT NOT NULL DEFAULT '';     -- 公開集氣的日期（兩週後還沒實現就算失敗）
ALTER TABLE wishes ADD COLUMN item TEXT NOT NULL DEFAULT '';           -- 實現後的商品
ALTER TABLE wishes ADD COLUMN paid INTEGER NOT NULL DEFAULT 1;         -- 0：實現了，但金幣還不夠，存夠了自動買
ALTER TABLE wish_votes ADD COLUMN week TEXT NOT NULL DEFAULT '';       -- 哪一週集氣的
-- 已經公開的願望，從今天開始算兩週
UPDATE wishes SET public_day = date('now', '+8 hours') WHERE status = 'public';
