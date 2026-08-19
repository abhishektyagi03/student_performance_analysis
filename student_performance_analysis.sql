-- What are the total students, average study time, average attendance, average exam score, and average final grade?
SELECT
    COUNT(*) AS total_students,
    ROUND(AVG(study_time_hours), 2) AS avg_study_time,
    ROUND(AVG(attendance_percent), 2) AS avg_attendance,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset;


-- What is the average final exam score by gender?
SELECT
    gender,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY gender
ORDER BY avg_exam_score DESC;


-- Does study time affect students' final exam scores?
SELECT
    CASE
        WHEN study_time_hours < 2 THEN 'Low Study Time'
        WHEN study_time_hours < 4 THEN 'Medium Study Time'
        ELSE 'High Study Time'
    END AS study_time_category,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY
    CASE
        WHEN study_time_hours < 2 THEN 'Low Study Time'
        WHEN study_time_hours < 4 THEN 'Medium Study Time'
        ELSE 'High Study Time'
    END
ORDER BY avg_exam_score DESC; 

-- How does attendance affect final exam performance?
SELECT
    CASE
        WHEN attendance_percent < 60 THEN 'Low Attendance'
        WHEN attendance_percent < 80 THEN 'Moderate Attendance'
        ELSE 'High Attendance'
    END AS attendance_category,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY
    CASE
        WHEN attendance_percent < 60 THEN 'Low Attendance'
        WHEN attendance_percent < 80 THEN 'Moderate Attendance'
        ELSE 'High Attendance'
    END
ORDER BY avg_exam_score DESC;


-- Does sleep duration affect academic performance?
SELECT
    CASE
        WHEN sleep_hours < 6 THEN 'Less than 6 Hours'
        WHEN sleep_hours < 8 THEN '6-7 Hours'
        ELSE '8+ Hours'
    END AS sleep_category,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY
    CASE
        WHEN sleep_hours < 6 THEN 'Less than 6 Hours'
        WHEN sleep_hours < 8 THEN '6-7 Hours'
        ELSE '8+ Hours'
    END
ORDER BY avg_exam_score DESC;


-- Does parental education level influence student performance?
SELECT
    parental_education,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY parental_education
ORDER BY avg_exam_score DESC;


-- Does internet access affect academic performance?
SELECT
    internet_access,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY internet_access
ORDER BY avg_exam_score DESC;


-- Do extracurricular activities affect student performance?
SELECT
    extracurricular_activities,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY extracurricular_activities
ORDER BY avg_exam_score DESC; 


-- Does having a part-time job affect academic performance?
SELECT
    part_time_job,
    COUNT(*) AS total_students,
    ROUND(AVG(study_time_hours), 2) AS avg_study_time,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY part_time_job
ORDER BY avg_exam_score DESC;


-- Which students improved compared with their previous grade?
SELECT
    student_id,
    previous_grade,
    final_grade,
    ROUND(final_grade - previous_grade, 2) AS grade_improvement
FROM student_performance_dataset
WHERE final_grade > previous_grade
ORDER BY grade_improvement DESC;


-- Who are the Top 10 students based on final exam score?
SELECT
    student_id,
    gender,
    study_time_hours,
    attendance_percent,
    previous_grade,
    final_exam_score,
    final_grade
FROM student_performance_dataset
ORDER BY final_exam_score DESC
LIMIT 10;


-- Which students are at academic risk?

-- Here we define academic risk as attendance below 60% OR final exam score below 40.

SELECT
    student_id,
    gender,
    attendance_percent,
    study_time_hours,
    previous_grade,
    final_exam_score,
    final_grade
FROM student_performance_dataset
WHERE attendance_percent < 60
   OR final_exam_score < 40
ORDER BY final_exam_score ASC;


-- What is the average performance based on previous-grade ranges?
SELECT
    CASE
        WHEN previous_grade < 50 THEN 'Below 50'
        WHEN previous_grade < 70 THEN '50-69'
        WHEN previous_grade < 85 THEN '70-84'
        ELSE '85+'
    END AS previous_grade_category,
    COUNT(*) AS total_students,
    ROUND(AVG(final_exam_score), 2) AS avg_exam_score,
    ROUND(AVG(final_grade), 2) AS avg_final_grade
FROM student_performance_dataset
GROUP BY
    CASE
        WHEN previous_grade < 50 THEN 'Below 50'
        WHEN previous_grade < 70 THEN '50-69'
        WHEN previous_grade < 85 THEN '70-84'
        ELSE '85+'
    END
ORDER BY avg_exam_score DESC;

-- Rank students based on final exam score.

-- This is an important advanced SQL / Window Function question.

SELECT
    student_id,
    gender,
    final_exam_score,
    final_grade,
    DENSE_RANK() OVER (
        ORDER BY final_exam_score DESC
    ) AS performance_rank
FROM student_performance_dataset
ORDER BY performance_rank;

-- Which students have high study time and attendance but still have low exam scores?

-- This is useful for identifying students who may need additional academic support.

SELECT
    student_id,
    gender,
    study_time_hours,
    attendance_percent,
    previous_grade,
    final_exam_score,
    final_grade
FROM student_performance_dataset
WHERE study_time_hours >= 4
  AND attendance_percent >= 80
  AND final_exam_score < 50
ORDER BY final_exam_score ASC;