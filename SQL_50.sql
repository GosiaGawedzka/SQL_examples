"LeetCode: Crack SQL Interview in 50 Qs"


"1. Write a solution to find the ids of products that are both low fat and recyclable."

SELECT product_id from Products
WHERE low_fats = "Y" and recyclable = "Y";


"2. Find the names of the customer that are either:
referred by any customer with id != 2.
not referred by any customer.
"

SELECT name 
FROM Customer
WHERE referee_id != 2 or referee_id IS NULL;

"3. Write a solution to find the name, population, and area of the big countries."

SELECT name, population, area
FROM World
WHERE area >= 3000000 or population >= 25000000;

"4. Write a solution to find all the authors that viewed at least one of their own articles.
Return the result table sorted by id in ascending order."

SELECT DISTINCT author_id as id
FROM Views
WHERE viewer_id = author_id
ORDER BY author_id ASC;

"5. Write a solution to find the IDs of the invalid tweets. The tweet is invalid if the number of characters used in the content of the tweet is strictly greater than 15."

SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) >15;

"6. Write a solution to show the unique ID of each user, If a user does not have a unique ID replace just show null."

SELECT Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI
ON Employees.id = EmployeeUNI.id;

"7. Write a solution to report the product_name, year, and price for each sale_id in the Sales table."

SELECT Product.product_name, Sales.year, Sales.price
FROM Product
CROSS JOIN Sales
ON Sales.product_id = Product.product_id;


"8. Write a solution to find the IDs of the users who visited without making any transactions and the number of times they made these types of visits."

SELECT Visits.customer_id, COUNT(Visits.customer_id) as count_no_trans
FROM VisitS
LEFT JOIN Transactions
ON Visits.visit_id = Transactions.visit_id
WHERE Transactions.transaction_id IS NULL
GROUP BY Visits.customer_id;

"9. Write a solution to find all dates' id with higher temperatures compared to its previous calendar dates (yesterday)."

SELECT today.id
FROM Weather AS today
JOIN Weather AS yesterday
  ON DATEDIFF(today.recordDate, yesterday.recordDate) = 1
WHERE today.temperature > yesterday.temperature;

"10. The resulting table should have the machine_id along with the average time as processing_time, which should be rounded to 3 decimal places."

SELECT
    start_activity.machine_id,
    ROUND(AVG(end_activity.timestamp - start_activity.timestamp), 3) AS processing_time
FROM Activity AS start_activity
JOIN Activity AS end_activity
    ON start_activity.machine_id = end_activity.machine_id
   AND start_activity.process_id = end_activity.process_id
WHERE start_activity.activity_type = 'start'
  AND end_activity.activity_type = 'end'
GROUP BY start_activity.machine_id;


"11. Write a solution to report the name and bonus amount of each employee who satisfies either of the following:
The employee has a bonus less than 1000.
The employee did not get any bonus."

SELECT e.name, b.bonus
FROM Employee as e
LEFT JOIN Bonus as b
ON e.empId = b.empId
WHERE b.bonus < 1000 OR b.bonus IS NULL;


"12. Write a solution to find the number of times each student attended each exam.
Return the result table ordered by student_id and subject_name."

SELECT
    s.student_id,
    s.student_name,
    sub.subject_name,
    COUNT(e.subject_name) AS attended_exams
FROM Students AS s
CROSS JOIN Subjects AS sub
LEFT JOIN Examinations AS e
    ON e.student_id = s.student_id
   AND e.subject_name = sub.subject_name
GROUP BY
    s.student_id,
    s.student_name,
    sub.subject_name
ORDER BY
    s.student_id,
    sub.subject_name;

"13. Write a solution to find managers with at least five direct reports."

SELECT e.name
FROM Employee AS e
JOIN (
    SELECT managerId
    FROM Employee
    WHERE managerId IS NOT NULL
    GROUP BY managerId
    HAVING COUNT(*) >= 5
) AS m
    ON e.id = m.managerId;


"14. Write a solution to find the confirmation rate of each user."

SELECT
    s.user_id,
    ROUND(
        COALESCE(SUM(c.action = 'confirmed') / COUNT(c.user_id), 0),
        2
    ) AS confirmation_rate
FROM Signups AS s
LEFT JOIN Confirmations AS c
    ON s.user_id = c.user_id
GROUP BY s.user_id;

"15. Write a solution to report the movies with an odd-numbered ID and a description that is not boring.
Return the result table ordered by rating in descending order. "

SELECT *
FROM Cinema
WHERE NOT description = "boring" AND id % 2 = 1
ORDER BY rating DESC;


"16. Write a solution to find the average selling price for each product. average_price should be rounded to 2 decimal places. 
If a product does not have any sold units, its average selling price is assumed to be 0."

SELECT 
    p.product_id,
    ROUND(
        COALESCE(SUM(p.price * u.units) / SUM(u.units), 0),
         2
        ) AS average_price
FROM Prices as p
LEFT JOIN UnitsSold as u 
    ON p.product_id = u.product_id 
    AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY product_id;


"17. Write an SQL query that reports the average experience years of all the employees for each project, rounded to 2 digits."

SELECT
    p.project_id,
    ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project AS p
JOIN Employee AS e
    ON p.employee_id = e.employee_id
GROUP BY p.project_id;


"18. Write a solution to find the percentage of the users registered in each contest rounded to two decimals.
Return the result table ordered by percentage in descending order. In case of a tie, order it by contest_id in ascending order."

SELECT
    r.contest_id,
    ROUND(
        COUNT(DISTINCT r.user_id) * 100.0 /
        (SELECT COUNT(*) FROM Users),
        2
    ) AS percentage
FROM Register AS r
GROUP BY r.contest_id
ORDER BY percentage DESC, r.contest_id ASC;


"19. We define query quality as: 

The average of the ratio between query rating and its position.
We also define poor query percentage as:
The percentage of all queries with rating less than 3.
Write a solution to find each query_name, the quality and poor_query_percentage.
Both quality and poor_query_percentage should be rounded to 2 decimal places."

SELECT
    query_name,
    ROUND(AVG(rating / position), 2) AS quality,
    ROUND(AVG(rating < 3) * 100, 2) AS poor_query_percentage
FROM Queries
GROUP BY query_name;



"20. Write an SQL query to find for each month and country, the number of transactions and their total amount, the number of approved transactions and their total amount.
Return the result table in any order."

SELECT
    DATE_FORMAT(trans_date, '%Y-%m') AS month,
    country,
    COUNT(*) AS trans_count,
    SUM(state = 'approved') AS approved_count,
    SUM(amount) AS trans_total_amount,
    SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM Transactions
GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country;

"21. Write a solution to find the percentage of immediate orders in the first orders of all customers, rounded to 2 decimal places."

WITH FirstOrders AS (
    SELECT customer_id, MIN(order_date) AS first_order_date
    FROM Delivery
    GROUP BY customer_id
)
SELECT ROUND(
           100.0 * AVG(d.order_date = d.customer_pref_delivery_date),
           2
       ) AS immediate_percentage
FROM Delivery AS d
JOIN FirstOrders AS f
  ON d.customer_id = f.customer_id
 AND d.order_date = f.first_order_date;


"22. Write a solution to report the fraction of players that logged in again on the day after the day they first logged in, rounded to 2 decimal places. 
In other words, you need to determine the number of players who logged in on the day immediately following their initial login, and divide it by the number of total players."

"initial login dataset "

WITH FirstLogin AS (
    SELECT player_id, MIN(event_date) as first_login_date
    FROM Activity
    GROUP BY player_id
)

"Login on a next day after initial login"

SELECT ROUND(
    COUNT(DISTINCT a.player_id) /
    (SELECT COUNT(DISTINCT player_id) FROM Activity), 
    2
 ) AS fraction
FROM Activity AS a
JOIN FirstLogin AS f
  ON a.player_id = f.player_id
 AND a.event_date = f.first_login_date + INTERVAL 1 DAY;

"23. Write a solution to calculate the number of unique subjects each teacher teaches in the university."

SELECT 
  teacher_id,
  COUNT(DISTINCT(subject_id)) AS cnt
FROM Teacher
GROUP BY teacher_id;

"24. Write a solution to find the daily active user count for a period of 30 days ending 2019-07-27 inclusively.
 A user was active on someday if they made at least one activity on that day."

 SELECT
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY activity_date;

"25. Write a solution to find all sales that occurred in the first year each product was sold.
For each product_id, identify the earliest year it appears in the Sales table.
Return all sales entries for that product in that year.
Return a table with the following columns: product_id, first_year, quantity, and price.
Return the result in any order."

WITH Firstyear AS (
    SELECT product_id, MIN(year) as first_year
    FROM Sales
    GROUP BY product_id
)

SELECT 
    s.product_id,
    f.first_year,
    s.quantity,
    s.price
FROM Sales as s
JOIN Firstyear as f
ON s.product_id = f.product_id AND s.year = f.first_year;

"26. Write a solution to find all the classes that have at least five students.
Return the result table in any order."

SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(student) >= 5;

"27. Write a solution that will, for each user, return the number of followers.
Return the result table ordered by user_id in ascending order."

SELECT
    user_id,
    COUNT(follower_id) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id ASC;

"28. A single number is a number that appeared only once in the MyNumbers table.
Find the largest single number. If there is no single number, report null."

SELECT MAX(num) AS num
FROM (
    SELECT num 
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(*) = 1
) AS single_numbers;

"29. Write a solution to report the customer ids from the Customer table that bought all the products in the Product table."

SELECT customer_id
FROM Customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (
    SELECT COUNT(*)
    FROM Product
);

"30. Write a solution to report the ids and the names of all managers, the number of employees who report directly to them, and the average age of the reports rounded to the nearest integer.
Return the result table ordered by employee_id."

SELECT 
    e.employee_id,
    e.name,
    COUNT(e.employee_id) reports_count,
    ROUND(AVG(m.age),0) AS average_age
FROM Employees as e
RIGHT JOIN Employees as m
ON e.employee_id = m.reports_to
WHERE e.employee_id  IS NOT NULL
GROUP BY e.employee_id
ORDER BY e.employee_id;

"31. Employees can belong to multiple departments. When the employee joins other departments, they need to decide which department is their primary department. Note that when an employee belongs to only one department, their primary column is 'N'.
Write a solution to report all the employees with their primary department. For employees who belong to one department, report their only department."

WITH Primarydep AS (
    SELECT 
        employee_id,
        COUNT(employee_id) AS Count_Dep
    FROM Employee
    GROUP BY employee_id
)

SELECT 
    DISTINCT e.employee_id,
    e.department_id
FROM Employee as e
JOIN Primarydep as p
ON e.employee_id = p.employee_id
WHERE e.primary_flag = "Y" OR p.Count_Dep = 1;

"32. Report for every three line segments whether they can form a triangle."

SELECT
    x,
    y,
    z,
    CASE
        WHEN x + y > z
         AND x + z > y
         AND y + z > x
        THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;


"33. Find all numbers that appear at least three times consecutively."

SELECT DISTINCT l1.Num AS ConsecutiveNums
FROM Logs AS l1
JOIN Logs AS l2
  ON l2.Id = l1.Id + 1
 AND l2.Num = l1.Num
JOIN Logs AS l3
  ON l3.Id = l1.Id + 2
 AND l3.Num = l1.Num;

"OR ANOTHER SOLUTION USING LAG FUNCTION"

 WITH Compared AS (
    SELECT
        Id,
        Num,
        LAG(Id, 1) OVER (ORDER BY Id) AS prev_id,
        LAG(Id, 2) OVER (ORDER BY Id) AS prev2_id,
        LAG(Num, 1) OVER (ORDER BY Id) AS prev_num,
        LAG(Num, 2) OVER (ORDER BY Id) AS prev2_num
    FROM Logs
)
SELECT DISTINCT Num AS ConsecutiveNums
FROM Compared
WHERE Num = prev_num
  AND Num = prev2_num
  AND Id = prev_id + 1
  AND prev_id = prev2_id + 1;

"34. Write a solution to find the prices of all products on the date 2019-08-16."

SELECT product_id, new_price AS price
FROM Products
WHERE (product_id, change_date) IN (
    SELECT product_id, MAX(change_date)
    FROM Products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
)

UNION

SELECT product_id, 10 AS price
FROM Products
GROUP BY product_id
HAVING MIN(change_date) > '2019-08-16';

"ANOTHER SOLUTION VERSION"

SELECT
    p.product_id,
    COALESCE(
        (
            SELECT p2.new_price
            FROM Products AS p2
            WHERE p2.product_id = p.product_id
              AND p2.change_date <= '2019-08-16'
            ORDER BY p2.change_date DESC
            LIMIT 1
        ),
        10
    ) AS price
FROM (SELECT DISTINCT product_id FROM Products) AS p;


"35. There is a queue of people waiting to board a bus. However, the bus has a weight limit of 1000 kilograms, so there may be some people who cannot board.
Write a solution to find the person_name of the last person that can fit on the bus without exceeding the weight limit. The test cases are generated such that the first person does not exceed the weight limit.
Note that only one person can board the bus at any given turn."

WITH RunningWeights AS (
    SELECT
        person_name,
        turn,
        SUM(weight) OVER (ORDER BY turn) AS total_weight
    FROM Queue
)
SELECT person_name
FROM RunningWeights
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;


"36. Write a solution to calculate the number of bank accounts for each salary category. The salary categories are:
Low Salary: All the salaries strictly less than $20000.
Average Salary: All the salaries in the inclusive range [$20000, $50000].
High Salary: All the salaries strictly greater than $50000.
The result table must contain all three categories. If there are no accounts in a category, return 0."


WITH category_count AS (
    SELECT
        account_id,
        CASE
            WHEN income < 20000 THEN 'Low Salary'
            WHEN income <= 50000 THEN 'Average Salary'
            ELSE 'High Salary'
        END AS category
    FROM Accounts
),
categories AS (
    SELECT 'Low Salary' AS category
    UNION ALL SELECT 'Average Salary'
    UNION ALL SELECT 'High Salary'
),
counts AS (
    SELECT category, COUNT(account_id) AS accounts_count
    FROM category_count
    GROUP BY category
)
SELECT
    c.category,
    COALESCE(cnt.accounts_count, 0) AS accounts_count
FROM categories AS c
LEFT JOIN counts AS cnt
    ON c.category = cnt.category;


"37. Find the IDs of the employees whose salary is strictly less than $30000 and whose manager left the company. 
When a manager leaves the company, their information is deleted from the Employees table, but the reports still have their manager_id set to the manager that left.
Return the result table ordered by employee_id."

SELECT
    employee_id
FROM Employees
WHERE salary < 30000 and manager_id NOT IN (SELECT employee_id FROM Employees)
ORDER BY employee_id;





















