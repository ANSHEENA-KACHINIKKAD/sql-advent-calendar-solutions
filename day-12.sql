-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

select * from 
 (select u.user_name,DATE(m.sent_at) as Date ,count(m.message_id) as no_of_msg,
  DENSE_RANK() over(partition by 
  DATE(m.sent_at)  order by count(m.message_id) DESC) as rnk
from npn_users u JOIN npn_messages m
on u.user_id=m.sender_id
group by u.user_id,u.user_name,DATE(m.sent_at) )as result
where rnk=1 ;
