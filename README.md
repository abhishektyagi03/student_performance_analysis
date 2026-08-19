# student_performance_analysis
🎓 Student Performance Analysis — SQL Project 📌 Project Overview  This project focuses on analyzing student performance data using SQL to extract meaningful academic insights related to marks, attendance, study habits, gender, parental background, and other student-related factors.
he project demonstrates practical SQL skills including data exploration, filtering, aggregation, grouping, sorting, conditional analysis, subqueries, and business-focused analytical queries.

🎯 Project Objective

The main objective of this project is to analyze student data and answer important academic and business questions such as:

What is the average score of students?
Which students have the highest overall performance?
How does attendance affect student performance?
Does study time influence examination scores?
Which gender has the highest average performance?
How does parental education affect student results?
Which students are at risk of poor performance?
What is the distribution of student grades?
Which subjects have the highest average scores?
What factors are associated with better academic performance?
📊 Dataset

The dataset contains student-related academic and demographic information. Typical fields analyzed in this project include:

Column	Description
Student_ID	Unique student identifier
Gender	Gender of the student
Age	Age of the student
Study_Hours	Average study hours
Attendance	Student attendance percentage
Previous_Score	Previous academic score
Exam_Score	Current examination score
Parental_Education	Education level of parents
Internet_Access	Availability of internet access
Extracurricular_Activities	Participation in extracurricular activities
Final_Grade	Final academic grade/category

Note: Column names can be adjusted according to the actual dataset used in the SQL project.

🛠️ Technologies Used
SQL
MySQL
GitHub
CSV Dataset
🧠 SQL Concepts Used

This project covers several important SQL concepts:

SELECT
WHERE
ORDER BY
GROUP BY
HAVING
DISTINCT
CASE
Aggregate Functions
COUNT()
SUM()
AVG()
MIN()
MAX()
Conditional Filtering
Subqueries
Data Aggregation
Performance Analysis
Business Intelligence Queries
🔍 Key Business Questions
Q1. What is the average examination score of all students?
Q2. Which students have the highest examination scores?
Q3. What is the average score by gender?
Q4. Does attendance have an impact on examination performance?
Q5. What is the relationship between study hours and exam scores?
Q6. Which parental education group has the highest average student performance?
Q7. How many students fall into each performance category?
Q8. Which students have low attendance and low examination scores?
Q9. What are the top 10 performing students?
Q10. What factors are associated with higher academic performance?
📈 Example SQL Analysis
Average Examination Score
SELECT
    AVG(Exam_Score) AS Average_Exam_Score
FROM student_performance_analysis;
Average Score by Gender
SELECT
    Gender,
    AVG(Exam_Score) AS Average_Exam_Score
FROM student_performance_analysis
GROUP BY Gender
ORDER BY Average_Exam_Score DESC;
Top 10 Performing Students
SELECT
    Student_ID,
    Exam_Score
FROM student_performance_analysis
ORDER BY Exam_Score DESC
LIMIT 10;
Performance Based on Attendance
SELECT
    CASE
        WHEN Attendance >= 90 THEN 'Excellent Attendance'
        WHEN Attendance >= 75 THEN 'Good Attendance'
        ELSE 'Low Attendance'
    END AS Attendance_Category,
    AVG(Exam_Score) AS Average_Exam_Score
FROM student_performance_analysis
GROUP BY Attendance_Category
ORDER BY Average_Exam_Score DESC;
📂 Project Structure
Student-Performance-SQL-Analysis/
│
├── student_performance_analysis.sql
├── student_performance_dataset.csv
├── README.md
└── project_screenshot.png
💡 Key Insights

The analysis can help identify:

Average academic performance of students.
High-performing and low-performing students.
The relationship between attendance and examination scores.
The impact of study hours on academic performance.
Performance differences across demographic groups.
The relationship between parental education and student outcomes.
Students who may require additional academic support.
Performance categories and score distributions.
🚀 How to Run the Project
Step 1 — Download the Repository

Clone the repository using:

git clone https://github.com/your-username/Student-Performance-SQL-Analysis.git
Step 2 — Open MySQL

Open MySQL Workbench or another MySQL-compatible SQL environment.

Step 3 — Create/Select Database
CREATE DATABASE student_analysis;

USE student_analysis;
Step 4 — Create the Table

Run the table creation query from:

student_performance_analysis.sql
Step 5 — Import Dataset

Import the student performance CSV dataset into the table:

student_performance_analysis
Step 6 — Run Analysis Queries

Execute the analytical SQL queries provided in the SQL file.

📌 Project Highlights

✅ Real-world student performance analysis
✅ 10+ business-focused SQL questions
✅ Data aggregation and filtering
✅ Group-wise academic analysis
✅ Attendance and study-hour analysis
✅ Student performance analysis
✅ Conditional categorization using CASE
✅ Beginner-to-intermediate SQL concepts
✅ Portfolio-ready Data Analyst project

👨‍💻 Author
Abhishek Tyagi

MCA | Aspiring Data Analyst / Data Scientist

Skills:

SQL Python Excel Power BI Pandas NumPy Data Analysis

⭐ If You Like This Project

If you find this project useful, consider giving the repository a ⭐ Star on GitHub.

📜 License

This project is created for educational and portfolio purposes.
