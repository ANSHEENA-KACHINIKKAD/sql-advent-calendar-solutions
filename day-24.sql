-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

with totalcount as 
(select user_id,user_type,count(goal_status) as no_of_completed
from user_goals
where goal_status='Completed'
GROUP by user_id,user_type)
select user_type,AVG(no_of_completed) as average_completion
  from totalcount
  GROUP by user_type 
  ;
