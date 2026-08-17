# Student-Engagement-Analysis-Project
Analyzed student demographics, academic performance, and co-curricular participation using Excel, SQL, and Power BI.
# Student Engagement & Co-Curricular Activity Analysis

## Project Overview

This project analyzes student demographics, academic performance, and co-curricular activity participation using **Excel, SQL, and Power BI**.

The objective is to understand how student participation varies across departments, genders, academic performance levels, and different co-curricular activities.

The project follows an end-to-end data analysis workflow:

**Data Preparation → Excel Analysis → SQL Analysis → Power BI Dashboard**

## Dataset

The dataset contains **2,000 student records**.

Key attributes include:

- Student ID
- Student Name
- Age
- Gender
- Department
- Academic Year
- State
- Academic Score
- Co-Curricular Activity
- Hours Per Week
- Events Attended
- Age Group
- Participation Level

The dataset was created for portfolio and analytical practice purposes.

# Excel Analysis

Excel was used for data preparation, analysis, PivotTables, PivotCharts, and dashboard creation.

### Data Preparation

The dataset was prepared for analysis by:

- Removing duplicate records
- Identifying and handling missing values
- Removing leading/trailing spaces from text fields
- Standardizing Gender values
- Creating Age Groups
- Creating Participation Levels
- Preparing the final analysis dataset

### Excel Analysis

PivotTables and PivotCharts were used to analyze:

- Student count by department
- Student count by gender
- Co-curricular activity popularity
- Activity preference by gender
- Activity preference by department
- Average academic performance by participation
- Average hours spent per week by activity

### Excel Dashboard

The dashboard includes:

- Total Students
- Average Academic Score
- Average Events Attended
- Average Hours Per Week
- Students by Department
- Co-Curricular Activity Popularity
- Activity Preference by Gender
- Academic Performance by Participation Level
- Average Hours Per Week by Activity

Interactive slicers were used to filter the analysis.

# SQL Analysis

MySQL was used to perform structured analysis on the student dataset.

The SQL analysis includes:

### 1. Total Number of Students

Calculated the total number of students in the dataset.

### 2. Students by Department

Identified the number of students belonging to each department.

### 3. Student Distribution by Gender

Analyzed the gender distribution of the student population.

### 4. Most Popular Co-Curricular Activities

Ranked activities based on the number of participating students.

### 5. Activity Preference by Gender

Compared co-curricular activity preferences across genders.

### 6. Activity Preference by Department

Analyzed which activities are preferred across different academic departments.

### 7. Average Academic Score by Department

Compared academic performance across departments.

### 8. Activities with Highest Average Hours per Week

Identified activities requiring the highest average weekly time commitment.

### 9. Top 10 Students by Academic Score

Identified the highest-performing students based on academic score.

### 10. Department Ranking by Average Academic Score

Ranked departments using the SQL `RANK()` window function.

### 11. Highest-Scoring Student from Each Department

Used `ROW_NUMBER()` and `PARTITION BY` to identify the highest-scoring student within each department.

## SQL Concepts Demonstrated

- SELECT
- COUNT()
- AVG()
- GROUP BY
- ORDER BY
- ROUND()
- LIMIT
- Aggregate functions
- Window functions
- RANK()
- ROW_NUMBER()
- PARTITION BY
- Subqueries

# Power BI Dashboard

Power BI was used to convert the analysis into an interactive dashboard.

### KPI Cards

- Total Students
- Average Academic Score
- Average Events Attended
- Average Hours Per Week

### Dashboard Visualizations

- Students by Department
- Co-Curricular Activity Popularity
- Activity Preference by Gender
- Academic Performance by Participation Level
- Average Hours Per Week by Activity

### Interactive Filters

The dashboard includes slicers for exploring the data by:

- Department
- Gender
- Year
- State
- Co-Curricular Activity

# Key Analytical Questions

The project was designed to answer questions such as:

- Which department has the highest number of students?
- Which co-curricular activities are most popular?
- How do activity preferences differ by gender?
- How do activity preferences differ across departments?
- Which departments have the highest average academic scores?
- Which activities require the most time per week?
- Who are the top-performing students?
- Which department ranks highest based on average academic performance?
- Who is the highest-scoring student within each department?
