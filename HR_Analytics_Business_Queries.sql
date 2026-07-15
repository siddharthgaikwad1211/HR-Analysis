USE hr_analysis;

-- 1. How many employees are there in the company?
select distinct COUNT(EmpID) from hr_data;

-- 2. How many employees are in each department?
select distinct Department, COUNT(EmpID) from hr_data group by Department;

-- 3. What is the gender distribution of employees?
select distinct Gender, COUNT(EmpID) from hr_data group by Gender;

-- 4. How many employees have left the company, and how many are still working?
select Attrition, COUNT(EmpID) from hr_data group by Attrition;

-- 5. What is the average monthly salary of all employees?
SELECT ROUND(AVG(MonthlyIncome),2) from hr_data;

-- 6. What are the minimum and maximum monthly salaries?
SELECT MAX(MonthlyIncome), MIN(MonthlyIncome) from hr_data;

-- 7. What is the average age of employees in each department?
select distinct Department, ROUND(AVG(Age),2) from hr_data group by Department;

-- 8. Which are the top 10 highest-paid employees?
select EmpID, MonthlyIncome from hr_data ORDER BY MonthlyIncome LIMIT 10;

-- 10. How many employees belong to each Job Role? 
select JobRole, COUNT(EmpID) AS Total_Emp from hr_data group by JobRole;

-- 11. Which departments have an attrition rate higher than the company average?
SELECT Department, ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) *100.0 /COUNT(*),2) AS Attritio_rate
From hr_data
GROUP BY Department
HAVING ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) *100.0 /COUNT(*),2) 
>
(SELECT ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) *100.0 /COUNT(*),2) from hr_data
);

-- 12. Which Job Roles have the highest average monthly income?
SELECT jobrole, round(AVG(MonthlyIncome),2) AS AVG_SALARY FROM hr_data GROUP BY JobRole
ORDER BY AVG_SALARY DESC ;

-- Compare the average monthly income of employees who work overtime versus those who do not.
SELECT OverTime, ROUND(AVG(MonthlyIncome),2) AS avg_salary from hr_data GROUP BY OverTime;

-- 14. Which departments have the highest average Job Satisfaction?
select Department, AVG(JobSatisfaction) avg_stifaction from hr_data group by Department order by avg_stifaction desc;

-- 15. Which departments have employees with more than 10 years at the company on average?
USE hr_analysis;
SELECT
    Department,
    ROUND(AVG(YearsAtCompany), 2) AS Avg_Years_At_Company
FROM hr_data
GROUP BY Department
HAVING AVG(YearsAtCompany) > 10
ORDER BY Avg_Years_At_Company ;

-- 16. Categorize employees based on salary.
select CASE WHEN SalarySlab = 'Upto 5k' THEN 'LOW'
								When SalarySlab = '5k-10k' THEN 'Meadium' ELSE 'HIGH' END AS Salary_category , COUNT(*) AS COUNT 
                                from hr_data
                                GROUP BY Salary_category
                                ORDER BY COUNT DESC;
                                
-- 17.Which age groups have an attrition rate higher than the company's overall attrition rate?
SELECT AgeGroup , ROUND(sum(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*) * 100,2) AS Attrition_rate FROM hr_data GROUP BY AgeGroup
HAVING ROUND(sum(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*) * 100,2) > (SELECT ROUND(sum(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*) * 100,2) from hr_data)
ORDER BY Attrition_rate DESC;

-- 18. Compare average years at the company for employees who left versus those who stayed.
SELECT Attrition, ROUND(AVG(YearsAtCompany),2) AS AVG_of_worked_years FROM hr_data GROUP BY Attrition ORDER BY AVG_of_worked_years DESC;

-- 20. Find departments where the average Performance Rating is greater than 3.
SELECT department, ROUND(AVG(PerformanceRating),2) FROM hr_data GROUP BY department
HAVING AVG(PerformanceRating) > 3;

-- 21. Which employees earn more than the company's average monthly income?
SELECT EmpID, Department, JobRole, MonthlyIncome from hr_data
where MonthlyIncome > (SELECT AVG(MonthlyIncome) from hr_data); 

-- 22. Compare attrition between employees who work overtime and those who do not.
SELECT attrition, OverTime ,COUNT(EmpID) from hr_data GROUP BY attrition,OverTime;

-- 23. Which Job Levels have the highest average salary?
SELECT JobLevel, ROUND(AVG(MonthlyIncome),2) AS AVG_Salary from hr_data GROUP BY JobLevel ORDER BY AVG_Salary DESC;

-- 24. Find departments where the average Work-Life Balance is below the company average.
SELECT Department, ROUND(AVG(WorkLifeBalance),2) AS AVG_WorkLife_Balence FROM hr_data GROUP BY Department 
HAVING AVG(WorkLifeBalance)  < (SELECT AVG(WorkLifeBalance) FROM hr_data);

-- 26. Rank employees by Monthly Income within each Department.
USE hr_analysis;
SELECT EmpID, Department, MonthlyIncome, Rank() Over(partition by Department Order By MonthlyIncome DESC) AS salary_rank from hr_data;

-- 27. Find the Top 3 highest-paid employees in each Department.
with Salary_Rank AS (
	SELECT EmpID, 
		   Department, 
           MonthlyIncome, 
           Rank() Over(partition by Department Order By MonthlyIncome DESC) AS sr 
           from hr_data
	)
SELECT * FROM Salary_Rank
WHERE sr <= 3;

-- 28. Find the employee with the highest salary in each Job Role.
with Salary_Rank AS (
	SELECT EmpID, 
		   Department,
		   JobRole,
           MonthlyIncome, 
           ROW_NUMBER() Over(partition by JobRole Order By MonthlyIncome DESC) AS sr 
           from hr_data
	)
SELECT * FROM Salary_Rank
WHERE sr = 1;

-- 40. Build an HR Performance Score using CASE WHEN.

WITH Performance_Rating AS(
	SELECT EmpID,
		   JobRole,
           Department,
           MonthlyIncome,
           PerformanceRating,
           JobSatisfaction,
           WorkLifeBalance,
           OverTime,
           (CASE WHEN PerformanceRating >= 3 THEN 3 ELSE 1 END +
			CASE WHEN JobSatisfaction >= 3 THEN 2 ELSE 0 END +
			CASE WHEN WorkLifeBalance >= 3 THEN 2 ELSE 0 END +
			CASE WHEN OverTime = 'No' THEN 1 ELSE 0 END) AS Score
			FROM hr_data)
	SELECT *,
    CASE 
		WHEN Score >= 7 THEN 'Excellent'
		WHEN Score >= 5 THEN 'Good'
        WHEN Score >= 3 THEN 'Average'
        ELSE 'Needs Improvement'
        END AS Perfomeance_category
	FROM Performance_Rating
    order by Score DESC;	
        
SELECT distinct overtime from hr_data;