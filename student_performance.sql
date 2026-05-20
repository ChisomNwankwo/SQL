-- BASIC LEVEL --
-- 1. Display students whose final_exam_score is greater than 85.
SELECT student_id, final_exam_score
FROM students
WHERE final_exam_score > 85;

-- 2. Count the number of students in each mental_state
SELECT mental_state, COUNT(student_id) AS no_of_students
FROM students
GROUP BY mental_state;

-- 3. Find students with attendance_percentage below 70.
SELECT student_id, attendance_percentage
FROM students
WHERE attendance_percentage < 70;

-- Intermediate Level --
-- 4. Find the average final_exam_score grouped by gender.
SELECT gender, ROUND(AVG(final_exam_score),2) AS avg_final_exam_score
FROM students
GROUP BY gender;

-- 5. Find the top 10 students with the highest focus_score.
SELECT student_id, focus_score
FROM students
WHERE focus_score IS NOT NULL
ORDER BY 2 DESC
LIMIT 10;

-- 6. Find students whose procrastination_index is above the overall average.
SELECT student_id, procrastination_index 
FROM students
WHERE procrastination_index > (SELECT AVG(procrastination_index) FROM students);

-- CTE LEVEL --
-- 7. Using a CTE, calculate the average final_exam_score per city_type and return only those above the overall average score.
WITH CTE AS (
			SELECT city_type,
					ROUND(AVG(final_exam_score),2) AS avg_final_exam_score
			FROM students
			GROUP BY city_type
)
		SELECT *
		FROM CTE
		WHERE avg_final_exam_score > (SELECT AVG(final_exam_score) FROM students);
		
-- 8. Using a CTE, categorize students into High, Medium, and Low stress groups based on stress_level, then count students in each group.
WITH CTE AS (
			SELECT student_id,
					(CASE WHEN stress_level >= 1 AND stress_level <= 3 THEN 'Low'
							WHEN stress_level >= 4 AND stress_level <= 7 THEN 'Medium'
							ELSE 'High'
							END) AS stress_group,
					stress_level
			FROM students
			)
			SELECT stress_group, COUNT(student_id)
			FROM CTE
			GROUP BY stress_group;
			
-- 9. Using a CTE, find the average sleep_hours and final_exam_score for each learning_style.
WITH CTE AS (
			SELECT learning_style,
					ROUND(AVG(sleep_hours),2) AS avg_sleep_hrs,
					ROUND(AVG(final_exam_score)) AS avg_final_exam_score
			FROM students
			GROUP BY 1
			)
			SELECT *
			FROM CTE;

-- WINDOW FUNCTION LEVEL --
-- 10. Rank students by final_exam_score from highest to lowest.
SELECT student_id, 
		final_exam_score,
		DENSE_RANK() OVER (ORDER BY final_exam_score DESC) AS rank_no
FROM students;

-- 11. Assign a row number to students within each performance_category ordered by focus_score.
SELECT student_id,
		performance_category,
		focus_score,
		ROW_NUMBER() OVER (PARTITION BY performance_category ORDER BY focus_score) AS row_no
FROM students;

-- 12. Find the top 3 students in each city_type based on final_exam_score.
WITH CTE AS (
			SELECT student_id,
					city_type,
					final_exam_score,
					ROW_NUMBER() OVER (PARTITION BY city_type ORDER BY final_exam_score DESC) AS rank_no
			FROM students
			)
			SELECT *
			FROM CTE
			WHERE rank_no <= 3;
			
-- 13. Use NTILE(4) to divide students into 4 performance groups based on final_exam_score
SELECT student_id,
		final_exam_score,
		NTILE(4) OVER (ORDER BY final_exam_score) AS performance_group
FROM students;



