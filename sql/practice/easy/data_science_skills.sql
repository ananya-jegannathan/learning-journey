-- ============================================================
-- Problem: Data Science Skills
-- Source: DataLemur (Easy)
-- Concepts: GROUP BY, HAVING
-- ============================================================

-- Question:
-- Given a table of candidates and their skills, you're tasked with finding the
-- candidates best suited for an open Data Science job. You want to find candidates
-- who are proficient in Python, Tableau, and PostgreSQL.
-- Write a query to list the candidates who possess all of the required skills for the
-- job. Sort the output by candidate ID in ascending order.
-- Assumption: There are no duplicates in the candidates table.
-- candidates Table:
-- Column Name	Type
-- candidate_id	integer
-- skill	    varchar

-- My solution:
SELECT
    candidate_id
FROM
    candidates
WHERE
    upper(skill) IN ('PYTHON', 'TABLEAU', 'POSTGRESQL')
GROUP BY
    candidate_id
HAVING
    count(skill) = 3
ORDER BY
    candidate_id;

-- Notes:
-- The query selects candidate IDs from the candidates table where the skill is one of
-- the required skills. The UPPER() function is used to
-- ensure that the skill comparison is case-insensitive.
-- The results are grouped by candidate_id, and the HAVING clause ensures that only
-- candidates with all three required skills are included in the final output.
-- Finally, the results are ordered by candidate_id in ascending order.
