-- Claude 看旗子圖案寫的審核建議（老師在後台看得到，通過或退回還是老師決定）
ALTER TABLE flags ADD COLUMN draft_kind TEXT NOT NULL DEFAULT '';
ALTER TABLE flags ADD COLUMN draft_note TEXT NOT NULL DEFAULT '';
