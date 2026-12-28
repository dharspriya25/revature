-- q1. employees earning more than 50000
SELECT emp_name, salary FROM Employee
WHERE salary > 50000;

-- q2. find the highest salary
SELECT MAX(salary) AS highest_salary
FROM Employee;

-- q3. department-wise employee count
SELECT department_id, COUNT(*) AS total_employees
FROM Employee GROUP BY department_id;

-- q4. employee names starting with a
SELECT * FROM Employee
WHERE emp_name LIKE 'A%';

-- q5. second highest distinct salary
SELECT MAX(salary) AS second_highest_salary FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);

-- q6. employee and department names
SELECT e.emp_name, d.department_name FROM Employee e
INNER JOIN Department d ON e.department_id = d.department_id;

-- q7. departments having more than two employees
SELECT department_id, COUNT(*) AS total_employees FROM Employee
GROUP BY department_id HAVING COUNT(*) > 2;

-- q8. employees earning more than average salary
SELECT emp_name, salary FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

-- q9. highest paid employee in each department
SELECT e.department_id, e.emp_name, e.salary FROM Employee e
WHERE e.salary = (SELECT MAX(e2.salary) FROM Employee e2 WHERE e2.department_id = e.department_id);

-- q10. employees earning more than their managers
SELECT e.emp_name AS employee_name, e.salary AS employee_salary, m.emp_name AS manager_name, m.salary AS manager_salary
FROM Employee e JOIN Employee m ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- q11. third highest distinct salary
SELECT DISTINCT salary FROM Employee
ORDER BY salary DESC LIMIT 1 OFFSET 2;

-- q12. employees earning more than department average
SELECT emp_name, department_id, salary FROM Employee e
WHERE salary > (SELECT AVG(e2.salary) FROM Employee e2 WHERE e2.department_id = e.department_id);

-- q13. departments without employees
SELECT d.department_name FROM Department d
LEFT JOIN Employee e ON d.department_id = e.department_id
WHERE e.emp_id IS NULL;

-- q14. manager with maximum direct reports
SELECT manager_id, COUNT(*) AS total_reports FROM Employee
WHERE manager_id IS NOT NULL GROUP BY manager_id ORDER BY total_reports DESC LIMIT 1;

-- q15. find duplicate salaries
SELECT salary, COUNT(*) AS occurrence_count FROM Employee
GROUP BY salary HAVING COUNT(*) > 1;

-- q16. second highest salary in each department
SELECT dept_id, MAX(salary) AS second_highest_salary FROM Employee e
WHERE salary < (SELECT MAX(e2.salary) FROM Employee e2 WHERE e2.dept_id = e.dept_id) GROUP BY dept_id;

-- q17. employees who earn the same salary
SELECT e1.emp_name AS employee1, e2.emp_name AS employee2, e1.salary
FROM Employee e1 JOIN Employee e2 ON e1.salary = e2.salary AND e1.emp_id < e2.emp_id;

-- q18. rank employees based on salary
SELECT emp_name, salary, RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM Employee;

-- q19. top two salary ranks in each department
SELECT dept_id, emp_name, salary, salary_rank FROM (
    SELECT dept_id, emp_name, salary, DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS salary_rank
    FROM Employee
) AS ranked_employees WHERE salary_rank <= 2;

-- q20. department salary contribution
SELECT dept_id, SUM(salary) AS total_salary,
ROUND(SUM(salary) * 100.0 / (SELECT SUM(salary) FROM Employee), 2) AS salary_percentage
FROM Employee GROUP BY dept_id;
