-- Check a draft against the evidence
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.fees (id TEXT PRIMARY KEY, size TEXT, units BIGINT, draft BIGINT);

INSERT INTO unishop.fees VALUES ('A', 'small', 2, 2), ('B', 'medium', 4, 6), ('C', 'large', 8, 8);

SELECT id, size, units, draft
FROM unishop.fees
ORDER BY id;

SELECT id, units, draft
FROM unishop.fees
WHERE units <> draft;
