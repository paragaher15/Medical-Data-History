-- Task 1: Show first name, last name, and gender of male patients
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- Task 2: Show first name and last name of patients without allergies
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL OR allergies = '';

-- Task 3: Show first name of patients starting with 'C'
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- Task 4: Show first name and last name of patients weighing 100-120
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- Task 5: Update allergies to 'NKA' if NULL
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;

-- Task 6: Show full name by concatenating first and last name
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- Task 7: Show first name, last name, and province name
SELECT p.first_name, p.last_name, pn.province_name
FROM patients p
JOIN province_names pn ON p.province_id = pn.province_id;

-- Task 8: Count patients born in 2010
SELECT COUNT(*) AS birth_year_2010
FROM patients
WHERE YEAR(birth_date) = 2010;

-- Task 9: Patient with greatest height
SELECT first_name, last_name, height
FROM patients
ORDER BY height DESC
LIMIT 1;

-- Task 10: Show patients with specific IDs
SELECT *
FROM patients
WHERE patient_id IN (1, 15, 34, 879, 1000);

-- Task 11: Total number of admissions
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- Task 12: Admissions with same day admission and discharge
SELECT *
FROM admissions
WHERE admission_date = discharge_date;

-- Task 13: Total admissions for patient_id 579
SELECT COUNT(*)
FROM admissions
WHERE patient_id = 579;

-- Task 14: Unique cities in province 'NS'
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

-- Task 15: Patients with height>160 and weight>70
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160 AND weight > 70;

-- Task 16: Unique birth years
SELECT DISTINCT YEAR(birth_date) AS b_year
FROM patients
ORDER BY b_year ASC;

-- Task 17: Unique first names occurring once
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1;

-- Task 18: patient_id and first_name starting and ending with 's', >=6 chars
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 's%' AND first_name LIKE '%s'
AND LENGTH(first_name) >= 6;

-- Task 19: Patients diagnosed with Dementia
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
WHERE diagnosis = 'Dementia';

-- Task 20: Patients' first_name ordered by length then alphabetically
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name), first_name ASC;

-- Task 21: Total male and female patients
SELECT
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS total_males,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS total_females
FROM patients;

-- Task 22: (Duplicate of Task 21)
SELECT
    SUM(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS total_males,
    SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS total_females
FROM patients;

-- Task 23: Patients admitted multiple times for same diagnosis
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(diagnosis) > 1;

-- Task 24: City and total patients ordered by count descending
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;

-- Task 25: Full name and role (Patient/Doctor)
SELECT first_name, last_name, 'Patient' AS role
FROM patients
UNION
SELECT first_name, last_name, 'Doctor' AS role
FROM doctors;

-- Task 26: Allergies ordered by popularity
SELECT allergies, COUNT(*) AS total_patients
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_patients DESC;

-- Task 27: Patients born in 1970s
SELECT first_name, last_name, birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC;

-- Task 28: Full name with last_name uppercase, first_name lowercase
SELECT CONCAT(UPPER(last_name), ',', LOWER(first_name)) AS full_name
FROM patients
ORDER BY first_name DESC;

-- Task 29: Province_id and total height >=7000
SELECT province_id, SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;

-- Task 30: Weight difference for patients with last_name 'Maroni'
SELECT MAX(weight) - MIN(weight) AS Weight_Difference
FROM patients
WHERE last_name = 'Maroni';

-- Task 31: Days of month and admission count
SELECT DAY(admission_date) AS day_of_month, COUNT(*) AS total_admissions
FROM admissions
GROUP BY day_of_month
ORDER BY total_admissions DESC;

-- Task 32: Patients grouped into weight groups
SELECT (FLOOR(weight/10)*10) AS weight_group, COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;

-- Task 33: Show patient_id, weight, height, isObese (BMI>30)
SELECT patient_id, weight, height,
CASE 
    WHEN (weight / POWER((height / 100), 2)) > 30 THEN 1
    ELSE 0
END AS isObese
FROM patients;

-- Task 34: Patients with Epilepsy attended by doctor Lisa (temp_password logic)
SELECT
  p.patient_id,
  p.first_name,
  p.last_name,
  d.specialty
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.primary_diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';

-- Task 35: Temp password for patients after first admission
SELECT
  p.patient_id,
  CONCAT(p.patient_id, LENGTH(p.last_name), YEAR(p.birth_date)) AS temp_password
FROM patients p
JOIN (
  SELECT patient_id, MIN(admission_date) AS first_admission_date
  FROM admissions
  GROUP BY patient_id
) fa ON p.patient_id = fa.patient_id
ORDER BY p.patient_id;
