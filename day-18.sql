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

select * from (SELECT subject,quiz_date,score,rank() over( partition by subject ORDER by quiz_date ) as rnk1
,rank() over( partition by subject ORDER by quiz_date DESC ) as rnk2
  from daily_quiz_scores) as RESULT 
where rnk1=1 or rnk2=1
  order by subject,quiz_date;
