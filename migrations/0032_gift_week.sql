-- 聖誕禮包：每人每週只能買一次，記住最近一次買的那週（週一的日期）
ALTER TABLE students ADD COLUMN gift_week TEXT NOT NULL DEFAULT '';
