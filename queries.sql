create database salary_survey;
use salary_survey;

drop table salary;

select * from salary;

-- Average Salary by Industry and Gender 
select Industry ,Gender,avg(Salary_in_INR) AS Average_Salary
from salary
group by Industry, Gender
order by Industry;


-- Total Salary Compensation by Job Title 

SELECT Job_Title,SUM(Annual_Salary + Additional_Monetary_Compensation) AS Total_Compensation
FROM salary
GROUP BY Job_Title
ORDER BY Total_Compensation DESC;

select Job_Title,sum(total_salary) as Total_Compensation
from salary
group by Job_Title
order by Total_Compensation desc;

-- Salary Distribution by Education Level 

select Education, avg(Salary_in_INR) as Average_salary , min(Salary_in_INR) as minimum_salary, max(Salary_in_INR) as max_salary
from salary 
group by Education
order by Education;

-- Number of Employees by Industry and Years of Experience
select Industry ,Experience_in_Field AS Years_of_Experience, COUNT(Industry) AS Employee_Count
FROM salary
GROUP BY Industry, Experience_in_Field
ORDER BY Industry;

-- Median Salary by Age Range and Gender
select ms.Age_Range, ms.Gender, round(avg(ms.Salary_in_INR),2) as median_salary
from (select Age_Range,Gender,Salary_in_INR, 
	row_number() over ( partition by Age_Range,Gender order by Salary_in_INR) as row_num, 
    count(*) over (partition by Age_Range, Gender ) as n
    from salary  ) as ms
where row_num in( floor((ms.n+1)/2 ),ceil((ms.n +1)/2))
group by ms.Age_Range, ms.Gender
order by ms.Age_Range;

# Job Titles with the Highest Salary in Each Country
select s.Country, s.Job_Title , s.Salary_in_INR
from salary s
inner join
(select country , max(Salary_in_INR) as max_salary
from salary group by country ) as ms
on s.Salary_in_INR = ms.max_salary and 
 s.country = ms.country
 order by s.country;
 
 
-- Average Salary by City and Industry
select City, Industry , avg(Salary_in_INR) as Avg_salary
from salary 
group by City, Industry
order BY city;


-- Percentage of Employees with Additional Monetary Compensation by Gender

select Gender,
round((sum(case when Additional_Monetary_Compensation >0 then 1 else 0 end)/ count(*) * 100),2) as percenatge
from salary
group by Gender
order BY gender;


-- Total Compensation by Job Title and Years of Experience

select Job_Title, Experience_Overall as Years_of_exp,
sum(total_salary) as Total_compensation
from salary
group by job_title,Experience_Overall
order by job_title;

-- Average Salary by Industry, Gender, and Education Level

select Industry, Education, gender ,
avg(Salary_in_INR) as Average_Salary
from salary
group by Industry, Gender, Education
order by Industry, Education , Gender;










 