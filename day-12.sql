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

select x.m_sent,x.user_name,x.message_count
from (
  select date(m.sent_at) as m_sent,u.user_name,count(m.message_id) as message_count, dense_rank() over (partition by date(m.sent_at) order by count(m.message_id) desc) as top_rank
  from npn_messages m
  join npn_users u on (u.user_id =  m.sender_id)
  group by 1,2 ) x
where x.top_rank = 1;
