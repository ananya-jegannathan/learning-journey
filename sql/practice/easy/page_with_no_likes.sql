-- ============================================================
-- Problem: Page With No Likes
-- Source: DataLemur (Easy)
-- Concepts: NOT EXISTS, Correlated Subquery
-- ============================================================

-- Question:
-- Assume you're given two tables containing data about Facebook Pages and their
-- respective likes (as in "Like a Facebook Page").
-- Write a query to return the IDs of the Facebook pages that have zero likes. The
-- output should be sorted in ascending order based on the page IDs.
-- pages Table:
-- Column Name	Type
-- page_id	    integer
-- page_name	varchar
-- page_likes Table:
-- Column Name	Type
-- user_id	    integer
-- page_id	    integer
-- liked_date	datetime

-- My solution:
SELECT
    page_id
FROM
    pages p
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            page_likes pl
        WHERE
            p.page_id = pl.page_id
    )
ORDER BY
    page_id;

-- Notes:
-- The query uses a correlated subquery to compare page IDs between
-- the pages and page_likes tables.
-- The NOT EXISTS clause is used to check for page IDs that do not exist 
-- in the page_likes table.
-- Finally, the results are ordered by page_id in ascending order.
