-- A) 3rd lowest salary from employee table
SELECT DISTINCT salary
FROM employees
ORDER BY salary ASC
LIMIT 2, 1;
-- B) Second lowest salary using subquery
SELECT MIN(salary) AS second_lowest_salary
FROM employees
WHERE salary > (
    SELECT MIN(salary) FROM employees
);
-- C) Average pending balance with conditions
SELECT open_branch_id, AVG(pending_balance) AS avg_pending_balance
FROM accounts
WHERE status = 'active'
GROUP BY open_branch_id
HAVING AVG(pending_balance) < 4300;
-- D) Pagination query
SELECT * 
FROM employees
LIMIT 10 OFFSET 20;
-- E) Total number of branch including head branch
SELECT COUNT(DISTINCT open_branch_id) AS total_branches
FROM accounts;
