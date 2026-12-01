-- 很快連續答錯被關掉提示的次數（只記當天，老師後台看）
ALTER TABLE students ADD COLUMN lock_day TEXT NOT NULL DEFAULT '';
ALTER TABLE students ADD COLUMN lock_n INTEGER NOT NULL DEFAULT 0;
