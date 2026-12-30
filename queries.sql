SELECT COUNT(*) FROM trials;

-- Question 1: How many trials are in each phase?
SELECT phases, COUNT(*) AS num_trials
FROM trials
GROUP BY phases
ORDER BY num_trials DESC;

-- Question 2: How many trials have each status?
SELECT status, COUNT(*) AS num_trials
FROM trials
GROUP BY status
ORDER BY num_trials DESC;

-- Question 3: Which 10 sponsors run the most trials?
SELECT sponsor, COUNT(*) AS num_trials
FROM trials
GROUP BY sponsor
ORDER BY num_trials DESC
LIMIT 10;

-- Question 4: How many trials started in each year?
SELECT startyear, COUNT(*) AS num_trials
FROM trials
WHERE startyear BETWEEN '2020' AND '2025'
GROUP BY startyear
ORDER BY startyear;

-- Question 5: What is the typical enrollment in each phase?
SELECT phases,
       COUNT(*) AS num_trials,
       ROUND(AVG(CAST(enrollment AS INTEGER))) AS average_enrollment
FROM trials
WHERE enrollment IS NOT NULL AND enrollment <> ''
GROUP BY phases;