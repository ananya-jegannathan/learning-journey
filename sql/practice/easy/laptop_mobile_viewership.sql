-- ============================================================
-- Problem: Laptop vs. Mobile Viewership
-- Source: DataLemur (Easy)
-- Concepts: CASE statements, Conditional Aggregation
-- ============================================================

-- Question:
-- Assume you're given the table on user viewership categorised by device type where
-- the three types are laptop, tablet, and phone.
-- Write a query that calculates the total viewership for laptops and mobile devices
-- where mobile is defined as the sum of tablet and phone viewership. Output the total
-- viewership for laptops as laptop_views and the total viewership for mobile
-- devices as mobile_views.
-- viewership Table
-- Column Name	Type
-- user_id	    integer
-- device_type	string ('laptop', 'tablet', 'phone')
-- view_time	timestamp

-- My solution:
SELECT
    SUM(
        CASE
            WHEN device_type = 'laptop' THEN 1
            ELSE 0
        END
    ) AS laptop_views,
    SUM(
        CASE
            WHEN device_type IN ('tablet', 'phone') THEN 1
            ELSE 0
        END
    ) AS mobile_views
FROM
    viewership;

-- Notes:
-- The query uses conditional aggregation to calculate the total viewership for
-- laptops and mobile devices.
-- The CASE statement is used to count the number of views for laptops and mobile
-- devices based on the device_type column.
-- The SUM function is used to aggregate the counts for each device type, resulting in
-- the total viewership for laptops and mobile devices.
