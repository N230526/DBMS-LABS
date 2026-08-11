USE gram_panchayat_db;
SHOW TABLES;
SELECT * FROM citizen;
SELECT * FROM certificate_type;
SELECT * FROM certificate_application;
SELECT * FROM panchayat_office;
ALTER TABLE 
certificate_application 
DROP COLUMN certificate_name;
ALTER TABLE panchayat_office
DROP COLUMN office_name;
ALTER TABLE certificate_application ADD Certificate_id INT;
ALTER TABLE certificate_application ADD office_id INT;
UPDATE Certificate_Application
SET certificate_id = 1
WHERE application_id = 1001;

UPDATE Certificate_Application
SET certificate_id = 4
WHERE application_id = 1002;

UPDATE Certificate_Application
SET certificate_id = 5
WHERE application_id = 1003;

UPDATE Certificate_Application
SET certificate_id = 1
WHERE application_id = 1004;

UPDATE Certificate_Application
SET certificate_id = 3
WHERE application_id = 1005;

UPDATE Certificate_Application
SET certificate_id = 2
WHERE application_id = 1006;
UPDATE Certificate_Application
SET office_id = 3
WHERE application_id = 1001;

UPDATE Certificate_Application
SET office_id = 2
WHERE application_id = 1002;

UPDATE Certificate_Application
SET office_id = 2
WHERE application_id = 1003;

UPDATE Certificate_Application
SET office_id = 4
WHERE application_id = 1004;

UPDATE Certificate_Application
SET office_id = 2
WHERE application_id = 1005;

UPDATE Certificate_Application
SET office_id = 3
WHERE application_id = 1006;
ALTER TABLE certificate_application ADD CONSTRAINT fk_citizen FOREIGN KEY (citizen_id)
 REFERENCES citizen(citizen_id); 
ALTER TABLE certificate_application ADD CONSTRAINT fk_certificate FOREIGN KEY (certificate_id)
 REFERENCES certificate_type(certificate_type_id);
ALTER TABLE certificate_application ADD CONSTRAINT fk_office FOREIGN KEY (office_id) 
REFERENCES panchayat_office(office_id);
SHOW CREATE TABLE certificate_application;
INSERT INTO certificate_application
(application_id,citizen_id,certificate_id,office_id,
application_date,purpose,application_status,
fee_paid,reference_number)
VALUES
(1010,999,1,1,'2026-08-01',
'Testing','Submitted',30.00,'GP20260010');
INSERT INTO certificate_application
(application_id,citizen_id,certificate_id,office_id,
application_date,purpose,application_status,
fee_paid,reference_number)
VALUES
(1011,101,99,1,'2026-08-01',
'Testing','Submitted',30.00,'GP20260011');
DELETE FROM citizen
WHERE citizen_id = 101;
DELETE FROM certificate_type
WHERE certificate_type_id = 1;
SELECT * FROM citizen;
SELECT * FROM certificate_application;
SELECT full_name FROM citizen ORDER BY full_name ASC;
SELECT DISTINCT village_name FROM citizen;
SELECT DISTINCT certificate_name FROM certificate_type;
SELECT DISTINCT office_name FROM panchayat_office;
SELECT * FROM certificate_application WHERE application_status ='pending';
SELECT * FROM citizen WHERE village_name = 'ramapuram';
SELECT * FROM certificate_application WHERE YEAR(application_date) = 2026;
SELECT * FROM certificate_application ORDER BY application_date DESC;
SELECT * FROM certificate_application
WHERE office_id = (SELECT office_id FROM panchayat_office WHERE office_name = 'Nuzvid Panchayat Office');
SELECT c.full_name
FROM citizen c
JOIN certificate_application ca
ON c.citizen_id = ca.citizen_id
JOIN certificate_type ct
ON ca.certificate_id = ct.certificate_type_id
WHERE ct.certificate_name = 'Income Certificate';
SELECT c.full_name
FROM citizen c
JOIN certificate_application ca
ON c.citizen_id = ca.citizen_id
JOIN certificate_type ct
ON ca.certificate_id = ct.certificate_type_id
WHERE ct.certificate_name = 'Income Certificate'
UNION
SELECT c.full_name
FROM citizen c
JOIN certificate_application ca
ON c.citizen_id = ca.citizen_id
JOIN certificate_type ct
ON ca.certificate_id = ct.certificate_type_id
WHERE ct.certificate_name = 'Residence Certificate';
SELECT *
FROM certificate_application
WHERE MONTH(application_date) = 1
UNION
SELECT *
FROM certificate_application
WHERE MONTH(application_date) = 2;
SELECT *
FROM citizen
WHERE village_name = 'Ramapuram'
UNION
SELECT *
FROM citizen
WHERE village_name = 'Lakshmipuram';
SELECT citizen_id
FROM certificate_application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM certificate_type
WHERE certificate_name = 'Income Certificate'
)
INTERSECT
SELECT citizen_id
FROM certificate_application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM certificate_type
WHERE certificate_name = 'Residence Certificate'
);
SELECT citizen_id
FROM certificate_application
WHERE YEAR(application_date) = 2025
INTERSECT
SELECT citizen_id
FROM certificate_application
WHERE YEAR(application_date) = 2026;
SELECT citizen_id
FROM certificate_application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM certificate_type
WHERE certificate_name = 'Income Certificate'
)
EXCEPT
SELECT citizen_id
FROM certificate_application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM certificate_type
WHERE certificate_name = 'Residence Certificate'
);
SELECT *
FROM certificate_application
WHERE YEAR(application_date) = 2026
EXCEPT
SELECT *
FROM certificate_application
WHERE YEAR(application_date) = 2025;
INSERT INTO certificate_application
(application_id,citizen_id,certificate_id,office_id,application_date,purpose,application_status,fee_paid,reference_number)
VALUES
(1010,999,1,1,'2026-08-01','Testing','Submitted',30,'GP20260010');
DELETE FROM citizen
WHERE citizen_id = 101;
SELECT full_name
FROM citizen
WHERE citizen_id IN
(
    SELECT citizen_id
    FROM certificate_application
);
SELECT *
FROM citizen
WHERE village_name IN
(
    SELECT c.village_name
    FROM citizen c
    JOIN certificate_application ca
        ON c.citizen_id = ca.citizen_id
    JOIN certificate_type ct
        ON ca.certificate_id = ct.certificate_type_id
    WHERE ct.certificate_name = 'Income Certificate'
);
SELECT full_name
FROM citizen
WHERE citizen_id NOT IN
(
    SELECT citizen_id
    FROM certificate_application
);
SELECT office_name
FROM panchayat_office
WHERE office_id NOT IN
(
    SELECT office_id
    FROM certificate_application
);
SELECT *
FROM citizen c
WHERE EXISTS
(
    SELECT *
    FROM certificate_application ca
    WHERE ca.citizen_id = c.citizen_id
);
SELECT *
FROM certificate_type ct
WHERE EXISTS
(
    SELECT *
    FROM certificate_application ca
    WHERE ca.certificate_id = ct.certificate_type_id
);
SELECT *
FROM citizen c
WHERE NOT EXISTS
(
    SELECT *
    FROM certificate_application ca
    WHERE ca.citizen_id = c.citizen_id
);
SELECT *
FROM certificate_type ct
WHERE NOT EXISTS
(
    SELECT *
    FROM certificate_application ca
    WHERE ca.certificate_id = ct.certificate_type_id
);
SELECT *
FROM citizen
WHERE date_of_birth > ANY
(
    SELECT date_of_birth
    FROM citizen
    WHERE village_name = 'Ramapuram'
);
SELECT *
FROM certificate_application
WHERE application_date > ANY
(
    SELECT ca.application_date
    FROM certificate_application ca
    JOIN panchayat_office po
        ON ca.office_id = po.office_id
    WHERE po.office_name = 'Nuzvid Panchayat Office'
);
SELECT *
FROM citizen
WHERE date_of_birth > ALL
(
    SELECT date_of_birth
    FROM citizen
    WHERE village_name = 'Ramapuram'
);
SELECT *
FROM certificate_application
WHERE application_date > ALL
(
    SELECT ca.application_date
    FROM certificate_application ca
    JOIN panchayat_office po
        ON ca.office_id = po.office_id
    WHERE po.office_name = 'Nuzvid Panchayat Office'
);
SELECT c.full_name, COUNT(ca.application_id) AS total_applications
FROM citizen c
JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
GROUP BY c.citizen_id, c.full_name
ORDER BY total_applications DESC
LIMIT 1;
SELECT po.office_name, COUNT(ca.application_id) AS total_applications
FROM panchayat_office po
JOIN certificate_application ca
    ON po.office_id = ca.office_id
GROUP BY po.office_id, po.office_name
ORDER BY total_applications DESC
limit 1;
SELECT ct.certificate_name, COUNT(ca.application_id) AS total_applications
FROM certificate_type ct
JOIN certificate_application ca
    ON ct.certificate_type_id = ca.certificate_id
GROUP BY ct.certificate_type_id, ct.certificate_name
HAVING COUNT(ca.application_id) > 5;
SELECT DISTINCT c.village_name
FROM citizen c
WHERE NOT EXISTS (
    SELECT 1
    FROM certificate_application ca
    WHERE ca.citizen_id = c.citizen_id
);
SELECT c.full_name
FROM citizen c
WHERE NOT EXISTS (
    SELECT ct.certificate_type_id
    FROM certificate_type ct
    WHERE NOT EXISTS (
        SELECT 1
        FROM certificate_application ca
        WHERE ca.citizen_id = c.citizen_id
          AND ca.certificate_id = ct.certificate_type_id
    )
);
SELECT certificate_id, COUNT(*) AS total_applications
FROM certificate_application
GROUP BY certificate_id;