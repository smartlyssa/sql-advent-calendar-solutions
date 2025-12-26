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

select x.subject, x.first, x.last
from (
    select subject,
    first_value(score) over win as first,
    last_value(score) over win as last,
    row_number() over win as rownum,
    rank() over (partition by subject order by quiz_date desc) as rank
    from daily_quiz_scores
    window win as (partition by subject order by quiz_date)
) x
where x.rank = 1;
