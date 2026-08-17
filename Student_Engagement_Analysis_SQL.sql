CREATE DATABASE Students_CoCurricular_activities_analysis;
USE Students_CoCurricular_activities_analysis;
SELECT * FROM student_data;

1. Total number of students
SELECT COUNT(*) AS Total_Students
FROM student_data;

2.Students in each department
SELECT
    Department,
    COUNT(*) AS Student_Count
FROM student_data
GROUP BY Department
ORDER BY Student_Count DESC;

3. Distribution by gender
SELECT
    Gender,
    COUNT(*) AS Student_Count
FROM student_data
GROUP BY Gender
ORDER BY Student_Count DESC;

4. Most popular co-curricular activities
SELECT
    Co_Curricular_Activity,
    COUNT(*) AS Student_Count
FROM student_data
GROUP BY Co_Curricular_Activity
ORDER BY Student_Count DESC;

5. Activity preference by gender
SELECT
    Gender,
    Co_Curricular_Activity,
    COUNT(*) AS Student_Count
FROM student_data
GROUP BY Gender, Co_Curricular_Activity
ORDER BY Gender, Student_Count DESC;

6.Activity preference by department
SELECT
    Department,
    Co_Curricular_Activity,
    COUNT(*) AS Student_Count
FROM student_data
GROUP BY Department, Co_Curricular_Activity
ORDER BY Department, Student_Count DESC;

7. Average academic score by department
SELECT
    Department,
    ROUND(AVG(Academic_Score), 2) AS Avg_Academic_Score
FROM student_data
GROUP BY Department
ORDER BY Avg_Academic_Score DESC;

8.Activities with highest average hours/week
SELECT
    Co_Curricular_Activity,
    ROUND(AVG(Hours_Per_Week), 2) AS Avg_Hours_Per_Week
FROM student_data
GROUP BY Co_Curricular_Activity
ORDER BY Avg_Hours_Per_Week DESC;

9. Top 10 students by academic score
SELECT
    Student_ID,
    Student_Name,
    Department,
    Academic_Score
FROM student_data
ORDER BY Academic_Score DESC
LIMIT 10;

10.Rank departments by average academic score
SELECT
    Department,
    ROUND(AVG(Academic_Score), 2) AS Avg_Academic_Score,
    RANK() OVER (
        ORDER BY AVG(Academic_Score) DESC
    ) AS Department_Rank
FROM student_data
GROUP BY Department;

11. Highest-scoring student from each department
SELECT
    Student_ID,
    Student_Name,
    Department,
    Academic_Score
FROM (
    SELECT
        Student_ID,
        Student_Name,
        Department,
        Academic_Score,
        ROW_NUMBER() OVER (
            PARTITION BY Department
            ORDER BY Academic_Score DESC
        ) AS rn
    FROM student_data
) AS ranked_students
WHERE rn = 1;