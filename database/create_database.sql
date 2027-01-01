
-- ============================================
-- PROJECT: Clinical Trial Data Management System
-- MODULE: Participant Management
-- DATABASE: my_patientss
-- ============================================

-- 1. Create participants table

CREATE TABLE participants (
    participant_id VARCHAR(25) PRIMARY KEY,
    age INT,
    sex VARCHAR(10),
    consent_status VARCHAR(10),
    screening_date DATE,
    eligibility_status VARCHAR(20)
);

-- 2. Insert fictional participant records

INSERT INTO participants (
    participant_id,
    age,
    sex,
    consent_status,
    screening_date,
    eligibility_status
)
VALUES
('SUB001', 25, 'Female', 'Yes', '2026-12-01', 'Eligible'),
('SUB002', 32, 'Male',   'Yes', '2026-12-02', 'Eligible'),
('SUB003', 29, 'Female', 'No',  '2026-12-03', 'Not Eligible'),
('SUB004', 45, 'Male',   'Yes', '2026-12-04', 'Pending'),
('SUB005', 25, 'Male',   'Yes', '2026-12-05', 'Not Eligible'),
('SUB006', 35, 'Female', 'Yes', '2026-12-06', 'Eligible'),
('SUB007', 41, 'Male',   'No',  '2026-12-07', 'Not Eligible'),
('SUB008', 30, 'Female', 'Yes', '2026-12-08', 'Eligible'),
('SUB009', 27, 'Male',   'Yes', '2026-12-09', 'Pending'),
('SUB010', 35, 'Female', 'No',  '2026-12-10', 'Not Eligible'),
('SUB011', 38, 'Female', 'Yes', '2026-12-11', 'Eligible'),
('SUB012', 52, 'Male',   'Yes', '2026-12-12', 'Pending'),
('SUB013', 23, 'Female', 'Yes', '2026-12-13', 'Eligible'),
('SUB014', 47, 'Male',   'No',  '2026-12-14', 'Not Eligible'),
('SUB015', 31, 'Female', 'Yes', '2026-12-15', 'Eligible'),
('SUB016', 60, 'Male',   'Yes', '2026-12-16', 'Not Eligible'),
('SUB017', 28, 'Female', 'Yes', '2026-12-17', 'Pending'),
('SUB018', 36, 'Male',   'Yes', '2026-12-18', 'Eligible'),
('SUB019', 44, 'Female', 'No',  '2026-12-19', 'Not Eligible'),
('SUB020', 33, 'Male',   'Yes', '2026-12-20', 'Eligible');
-- 3. Display all participants

SELECT *
FROM participants;

-- 4. Find male participants older than 32

SELECT
    participant_id,
    age,
    sex,
    screening_date
FROM participants
WHERE age > 32
AND sex = 'Male';

-- 5. Find eligible participants

SELECT *
FROM participants
WHERE eligibility_status = 'Eligible';

-- 6. Find participants without consent
-- and with pending eligibility

SELECT *
FROM participants
WHERE consent_status = 'No'
AND eligibility_status = 'Pending';

-- 7. Find female participants aged 35
-- Sort by age in descending order

SELECT
    participant_id,
    age,
    sex
FROM participants
WHERE age = 35
AND sex = 'Female'
ORDER BY age DESC;

-- 8. Count total participants

SELECT COUNT(*) AS total_participants
FROM participants;

-- 9. Count participants by eligibility status

SELECT
    eligibility_status,
    COUNT(*) AS participant_count
FROM participants
GROUP BY eligibility_status
ORDER BY participant_count DESC;


SELECT participant_id, sex
FROM participants
WHERE consent_status = 'No'
AND eligibility_status = 'Not Eligible'
ORDER BY sex DESC;


SELECT participant_id, age, sex, eligibility_status
FROM participants
WHERE age >= 30
AND consent_status = 'Yes'
ORDER BY age DESC;

SELECT participant_id, age, sex, eligibility_status
FROM participants
WHERE consent_status = 'Yes'
AND eligibility_status = 'Pending'
AND age BETWEEN 25 AND 40
ORDER BY age ASC;

SELECT status,
       MIN(screening_date) AS first_date,
       MAX(screening_date) AS last_date,
       MAX(screening_date) - MIN(screening_date) AS days_span
FROM subjects
GROUP BY status;

SELECT *
FROM subjects s
WHERE age = (SELECT MAX(age) FROM subjects WHERE status = s.status);