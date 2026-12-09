USE gram_panchayat_db;
SHOW TABLES;
SELECT * FROM Citizen;
SELECT * FROM Certificate_Type;
SELECT * FROM Panchayat_Office;
SELECT * FROM Certificate_Application;

SELECT MAX(application_date) AS latest_application_date
FROM Certificate_Application;
SELECT MIN(application_date) AS earliest_application_date
FROM Certificate_Application;
SELECT *
FROM Certificate_Application
WHERE application_date =
(
    SELECT MAX(application_date)
    FROM Certificate_Application
);
SELECT *
FROM Certificate_Application
WHERE application_date =
(
    SELECT MIN(application_date)
    FROM Certificate_Application
);
SELECT *
FROM Citizen
WHERE citizen_id IN
(
    SELECT citizen_id
    FROM Certificate_Application
    WHERE application_status = 'Approved'
);

SELECT *
FROM Certificate_Application
WHERE application_date >
(
    SELECT MIN(application_date)
    FROM Certificate_Application
);

SELECT *
FROM Certificate_Application
WHERE application_date <
(
    SELECT MAX(application_date)
    FROM Certificate_Application
);
SELECT *
FROM Citizen
WHERE citizen_id IN
(
    SELECT citizen_id
    FROM Certificate_Application
);
SELECT *
FROM Citizen
WHERE citizen_id NOT IN
(
    SELECT citizen_id
    FROM Certificate_Application
    WHERE application_status = 'Approved'
);


-- Task 5: Certificate types having at least one approved application
SELECT *
FROM Certificate_Type
WHERE certificate_id IN
(
    SELECT certificate_id
    FROM Certificate_Application
    WHERE application_status = 'Approved'
);


-- Task 6: Certificate types having no approved applications
SELECT *
FROM Certificate_Type
WHERE certificate_id NOT IN
(
    SELECT certificate_id
    FROM Certificate_Application
    WHERE application_status = 'Approved'
);


-- Task 7: Applications later than the average application date
-- If MySQL does not support AVG() on DATE correctly,
-- use the numeric-column alternative shown below.
SELECT *
FROM Certificate_Application
WHERE application_date >
(
    SELECT AVG(application_date)
    FROM Certificate_Application
);


-- Alternative using application_id if AVG(DATE) causes an error
SELECT *
FROM Certificate_Application
WHERE application_id >
(
    SELECT AVG(application_id)
    FROM Certificate_Application
);


-- Task 8: Certificate name and application date of latest application
SELECT
    C.certificate_name,
    A.application_date
FROM Certificate_Application A
JOIN Certificate_Type C
    ON A.certificate_id = C.certificate_id
WHERE A.application_date =
(
    SELECT MAX(application_date)
    FROM Certificate_Application
);


-- =========================================================
-- LEVEL 3 - MEDIUM TO ADVANCED
-- =========================================================

-- Task 1: Certificate type having the highest number of applications

SELECT
    C.certificate_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Certificate_Type C
    ON A.certificate_id = C.certificate_id
GROUP BY C.certificate_id, C.certificate_name
HAVING COUNT(*) =
(
    SELECT MAX(application_count)
    FROM
    (
        SELECT COUNT(*) AS application_count
        FROM Certificate_Application
        GROUP BY certificate_id
    ) AS X
);


-- Task 2: Panchayat Office having the highest number of applications

SELECT
    P.office_id,
    P.office_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Panchayat_Office P
    ON A.office_id = P.office_id
GROUP BY P.office_id, P.office_name
HAVING COUNT(*) =
(
    SELECT MAX(application_count)
    FROM
    (
        SELECT COUNT(*) AS application_count
        FROM Certificate_Application
        GROUP BY office_id
    ) AS X
);


-- Task 3: Certificate types having more applications
-- than the average number of applications per certificate type

SELECT
    C.certificate_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Certificate_Type C
    ON A.certificate_id = C.certificate_id
GROUP BY C.certificate_id, C.certificate_name
HAVING COUNT(*) >
(
    SELECT AVG(application_count)
    FROM
    (
        SELECT COUNT(*) AS application_count
        FROM Certificate_Application
        GROUP BY certificate_id
    ) AS X
);


-- Task 4: Panchayat Offices having more applications
-- than at least one other Panchayat Office (ANY)

SELECT
    P.office_id,
    P.office_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Panchayat_Office P
    ON A.office_id = P.office_id
GROUP BY P.office_id, P.office_name
HAVING COUNT(*) > ANY
(
    SELECT COUNT(*)
    FROM Certificate_Application
    GROUP BY office_id
);


-- Task 5: Panchayat Offices having more applications
-- than every other Panchayat Office (ALL)

SELECT
    P.office_id,
    P.office_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Panchayat_Office P
    ON A.office_id = P.office_id
GROUP BY P.office_id, P.office_name
HAVING COUNT(*) > ALL
(
    SELECT COUNT(*)
    FROM Certificate_Application
    GROUP BY office_id
    HAVING COUNT(*) <
    (
        SELECT MAX(office_count)
        FROM
        (
            SELECT COUNT(*) AS office_count
            FROM Certificate_Application
            GROUP BY office_id
        ) AS Y
    )
);


-- Task 6: Certificate type associated with latest application

SELECT
    C.certificate_name,
    A.application_date
FROM Certificate_Application A
JOIN Certificate_Type C
    ON A.certificate_id = C.certificate_id
WHERE A.application_date =
(
    SELECT MAX(application_date)
    FROM Certificate_Application
);


-- Task 7: Citizens who have submitted more than one application

SELECT
    C.citizen_id,
    C.full_name,
    COUNT(A.application_id) AS total_applications
FROM Citizen C
JOIN Certificate_Application A
    ON C.citizen_id = A.citizen_id
GROUP BY C.citizen_id, C.full_name
HAVING COUNT(A.application_id) > 1;


-- Task 8: Application status having the highest number
-- of applications

SELECT
    application_status,
    COUNT(*) AS total_applications
FROM Certificate_Application
GROUP BY application_status
HAVING COUNT(*) =
(
    SELECT MAX(status_count)
    FROM
    (
        SELECT COUNT(*) AS status_count
        FROM Certificate_Application
        GROUP BY application_status
    ) AS X
);


-- =========================================================
-- OPTIONAL: REAL-WORLD GRAM PANCHAYAT ANALYSIS
-- =========================================================

-- Task 1: Most recently submitted application

SELECT *
FROM Certificate_Application
WHERE application_date =
(
    SELECT MAX(application_date)
    FROM Certificate_Application
);


-- Task 2: First submitted application

SELECT *
FROM Certificate_Application
WHERE application_date =
(
    SELECT MIN(application_date)
    FROM Certificate_Application
);


-- Task 3: Citizens having at least one approved application

SELECT *
FROM Citizen
WHERE citizen_id IN
(
    SELECT citizen_id
    FROM Certificate_Application
    WHERE application_status = 'Approved'
);


-- Task 4: Certificate types that have applications
-- but no approved applications

SELECT *
FROM Certificate_Type
WHERE certificate_id IN
(
    SELECT certificate_id
    FROM Certificate_Application
)
AND certificate_id NOT IN
(
    SELECT certificate_id
    FROM Certificate_Application
    WHERE application_status = 'Approved'
);


-- Task 5: Panchayat Office receiving highest number of applications

SELECT
    P.office_id,
    P.office_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Panchayat_Office P
    ON A.office_id = P.office_id
GROUP BY P.office_id, P.office_name
HAVING COUNT(*) =
(
    SELECT MAX(office_count)
    FROM
    (
        SELECT COUNT(*) AS office_count
        FROM Certificate_Application
        GROUP BY office_id
    ) AS X
);


-- Task 6: Certificate types having more applications
-- than the average application count

SELECT
    C.certificate_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Certificate_Type C
    ON A.certificate_id = C.certificate_id
GROUP BY C.certificate_id, C.certificate_name
HAVING COUNT(*) >
(
    SELECT AVG(application_count)
    FROM
    (
        SELECT COUNT(*) AS application_count
        FROM Certificate_Application
        GROUP BY certificate_id
    ) AS X
);


-- Task 7: Certificate type with highest number of applications

SELECT
    C.certificate_name,
    COUNT(*) AS total_applications
FROM Certificate_Application A
JOIN Certificate_Type C
    ON A.certificate_id = C.certificate_id
GROUP BY C.certificate_id, C.certificate_name
ORDER BY total_applications DESC
LIMIT 1;


-- Task 8: Certificate Application Summary

SELECT
    C.certificate_name AS certificate_type,
    COUNT(A.application_id) AS total_applications,
    MIN(A.application_date) AS earliest_application_date,
    MAX(A.application_date) AS latest_application_date
FROM Certificate_Type C
JOIN Certificate_Application A
    ON C.certificate_id = A.certificate_id
GROUP BY C.certificate_id, C.certificate_name
ORDER BY total_applications DESC;