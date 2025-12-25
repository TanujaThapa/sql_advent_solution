-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH datess AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date) AS firstnum,
           ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date DESC) AS lastnum
    FROM daily_quiz_scores
)
SELECT 
    subject,
    MAX(CASE WHEN firstnum = 1 THEN score END) AS prev_score,
    MAX(CASE WHEN lastnum = 1 THEN score END) AS curr_score,
    MAX(CASE WHEN lastnum = 1 THEN score END) - MAX(CASE WHEN firstnum = 1 THEN score END) AS success
FROM datess
GROUP BY subject
ORDER BY subject;
