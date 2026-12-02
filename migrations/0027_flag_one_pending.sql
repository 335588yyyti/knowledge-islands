-- 每個人同時只能有一面待審核的旗子（連按送審不會存好幾份）
-- 先把重複的待審核旗子退掉，只留最新的一面
UPDATE flags SET status = 'rejected', note = '重複送出', decided = ts
  WHERE status = 'pending' AND id NOT IN (SELECT MAX(id) FROM flags WHERE status = 'pending' GROUP BY class_code, seat);
CREATE UNIQUE INDEX flags_one_pending ON flags(class_code, seat) WHERE status = 'pending';
