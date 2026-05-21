-- ============================================================
-- Problem: User's Third Transaction
-- Source: DataLemur (Medium)
-- Concepts: Window functions, ROW_NUMBER, PARTITION BY, CTE
-- ============================================================

-- Question:
-- Assume you are given the table below on Uber transactions made by users. 
-- Write a query to obtain the third transaction of every user. 
-- Output the user id, spend and transaction date.
-- transactions Table:
-- Column Name	    Type
-- user_id	        integer
-- spend	        decimal
-- transaction_date	timestamp

-- My solution:
WITH
    ordered_transactions AS (
        SELECT
            user_id,
            spend,
            transaction_date,
            ROW_NUMBER() OVER (
                PARTITION BY user_id ORDER BY transaction_date
            ) AS transaction_num
        FROM
            transactions
    )
SELECT
    user_id,
    spend,
    transaction_date
FROM
    ordered_transactions
WHERE
    transaction_num = 3;

-- Notes:
-- The query uses a CTE to assign a row number to each transaction for every user,
-- ordered by the transaction date.
-- The ROW_NUMBER() function is used to generate a sequential number for each
-- transaction within the partition of each user.
-- Finally, the main query selects the user id, spend, and transaction date for
-- transactions where the row number is 3, which corresponds to the third transaction
-- for each user.