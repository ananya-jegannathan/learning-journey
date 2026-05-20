-- ============================================================
-- Problem: Histogram of Tweets
-- Source: DataLemur
-- Concepts: CTE, GROUP BY, COUNT, EXTRACT
-- ============================================================

-- Question:
-- Assume you're given a table Twitter tweet data, write a query to obtain a histogram
-- of tweets posted per user in 2022.
-- Output the tweet count per user as the bucket and the number of Twitter users who
-- fall into that bucket.
-- In other words, group the users by the number of tweets they posted in 2022 and
-- count the number of users in each group.
-- tweets Table:
-- Column Name  Type
-- tweet_id     integer
-- user_id	    integer
-- msg	        string
-- tweet_date	timestamp

-- My solution:
WITH
    tweets_per_user AS (
        SELECT
            user_id,
            count(*) AS cnt
        FROM tweets
        WHERE
            EXTRACT(YEAR FROM tweet_date) = 2022
        GROUP BY user_id
    )
SELECT
    cnt AS tweet_bucket,
    count(*) AS users_num
FROM tweets_per_user
GROUP BY cnt
ORDER BY cnt;

-- Notes:
-- The inner query calculates the number of tweets each user posted in 2022 by
-- filtering the tweets based on the year and grouping by user_id.
-- The outer query then groups the results from the inner query by the number of
-- tweets (tweet_bucket),
-- and counts how many users fall into each bucket, resulting in a histogram of tweets
-- per user.