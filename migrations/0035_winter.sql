-- 🎒 寒假任務：寒假期間素養島過關的回合數
ALTER TABLE students ADD COLUMN winter_lit INTEGER NOT NULL DEFAULT 0;
-- 老師定案的寒假任務（1/21～2/10，過年 2/5 起不用做；之後可以在後台改）
INSERT OR IGNORE INTO settings (key, value) VALUES ('winter', '{"on":true,"start":"2027-01-21","end":"2027-02-10","rest":"2027-02-05","stamps":10,"wrong":10,"master":2,"subjects":["國語","數學"],"lit":5,"links":3,"need":2,"reward1":50,"reward2":100}');
