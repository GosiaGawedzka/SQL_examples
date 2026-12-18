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


