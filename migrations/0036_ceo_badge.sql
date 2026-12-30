-- 🎮 霸總的晚餐約會：驗證碼輸入錯誤次數與鎖定時間（錯 5 次鎖 10 分鐘）
ALTER TABLE students ADD COLUMN ceo_fails INTEGER NOT NULL DEFAULT 0;
ALTER TABLE students ADD COLUMN ceo_lock INTEGER NOT NULL DEFAULT 0;
