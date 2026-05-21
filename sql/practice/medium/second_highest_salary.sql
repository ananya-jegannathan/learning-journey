-- ============================================================
-- Problem: Second Highest Salary
-- Source: DataLemur (Medium)
-- Concepts: Window functions, DENSE_RANK, CTE
-- ============================================================

-- Question:
-- Imagine you're an HR analyst at a tech company tasked with analyzing employee
-- salaries.
-- Your manager is keen on understanding the pay distribution and asks you to
-- determine the second highest salary among all employees.
-- It's possible that multiple employees may share the same second highest salary. In
-- case of duplicate, display the salary only once.
-- employee Schema:
-- column_name	type	description
-- employee_id	integer	The unique ID of the employee.
-- name	string	The name of the employee.
-- salary	integer	The salary of the employee.
-- department_id	integer	The department ID of the employee.
-- manager_id	integer	The manager ID of the employee.

-- My solution:
WITH
    ranked_salaries AS (
        SELECT
            employee_id,
            name,
            salary,
            department_id,
            manager_id,
            DENSE_RANK() OVER (
                ORDER BY salary DESC
            ) AS salary_rank
        FROM
            employee
    )
SELECT DISTINCT
    salary AS second_highest_salary
FROM
    ranked_salaries
WHERE
    salary_rank = 2;

-- Notes:
-- The query uses a CTE to calculate the rank of each salary in descending order using
-- the DENSE_RANK() window function.
-- The main query then selects the distinct salary values where the rank is 2, which
-- corresponds to the second highest salary.
-- This ensures that if there are multiple employees with the same second highest
-- salary, it will only be displayed once.
