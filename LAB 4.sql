USE gram_panchayatdb;
SHOW TABLES;
select 
c.full_name as citizen_name,
ct.certificate_name as certificate_type
from citizen c
inner join certificate_application ca 
on c.citizen_id=ca.citizen_id
inner  join certificate_type ct 
on ca.certificate_name=ct.certificate_name;

SELECT
    c.full_name AS citizen_Name,
    po.office_name AS panchayat_office
FROM citizen c
INNER JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
INNER JOIN panchayat_office po
    ON ca.office_id = po.office_id;
SELECT
    ca.application_id AS application_iD,
    c.full_name AS citizen_name,
    ca.application_status AS application_status
FROM certificate_application ca
INNER JOIN citizen c
    ON ca.citizen_id = c.citizen_id;
SELECT
    c.full_name AS citizen_name,
    ct.certificate_name AS certificate_type,
    ca.application_date AS application_date
FROM citizen c
INNER JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
INNER JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id;
SELECT
    ca.application_id AS application_iD,
    c.full_name AS citizen_name,
    ct.certificate_name AS certificate_type,
    po.office_name AS panchayat_office,
    ca.application_status AS application_status
FROM certificate_application ca
INNER JOIN citizen c
    ON ca.citizen_id = c.citizen_id
INNER JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id
INNER JOIN panchayat_office po
    ON ca.office_id = po.office_id;
SELECT
    c.full_name AS citizen_name,
    ct.certificate_name AS certificate_type,
    po.office_name AS panchayat_office
FROM citizen c
INNER JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
INNER JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id
INNER JOIN panchayat_office po
    ON ca.office_id = po.office_id
WHERE ct.certificate_name = 'Income Certificate';
SELECT
    ca.application_id AS application_iD,
    c.citizen_id AS citizen_iD,
    c.full_name AS citizen_name,
    po.office_name AS panchayat_office
FROM citizen c
INNER JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
INNER JOIN panchayat_office po
    ON ca.office_id = po.office_id
WHERE po.office_name = 'Nuzvid';
SELECT
    ca.application_id AS application_iD,
    ct.certificate_name AS certificate_type,
    ct.des AS certificate_type,
    ca.application_status AS application_status
FROM certificate_application ca
INNER JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id;
SELECT
    c.full_name AS citizen_name,
    c.village_name AS village_name,
    ct.certificate_name AS certificate_type,
    po.office_name AS panchayat_office,
    ca.application_date AS application_date
FROM citizen c
INNER JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
INNER JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id
INNER JOIN panchayat_office po
    ON ca.office_id = po.office_id;
SELECT
    c.citizen_id AS citizen_iD,
    c.full_name AS citizen_came,
    c.village_name AS village_name,
    ct.certificate_type_id AS certificate_type_iD,
    ct.certificate_name AS certificate_type,
    ct.des AS certificate_type,
    po.office_id AS office_iD,
    po.office_name AS panchayat_office,
    ca.application_id AS application_iD,
    ca.application_date AS application_date,
    ca.application_status AS application_status
FROM citizen c
INNER JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id
INNER JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id
INNER JOIN panchayat_office po
    ON ca.office_id = po.office_id;
SELECT
    c.citizen_id AS citizen_iD,
    c.full_name AS citizen_name,
    ca.application_id AS application_iD,
    ca.application_status AS application_status
FROM citizen c
LEFT JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id;
SELECT
    ct.certificate_type_id AS certificate_type_iD,
    ct.certificate_name AS certificate_type,
    ca.application_id AS application_iD,
    ca.application_status AS application_status
FROM certificate_application ca
RIGHT JOIN certificate_type ct
    ON ca.certificate_id = ct.certificate_type_id;
SELECT
    c.citizen_id AS citizen_ID,
    c.full_name AS citizen_name,
    ca.application_id AS application_iD,
    ca.application_status AS application_status
FROM citizen c
LEFT JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id

UNION

SELECT
    c.citizen_id AS citizen_ID,
    c.full_name AS citizen_Name,
    ca.application_id AS application_iD,
    ca.application_status AS application_status
FROM citizen c
RIGHT JOIN certificate_application ca
    ON c.citizen_id = ca.citizen_id;
SELECT
    c.full_name AS citizen_Name,
    ct.certificate_name AS certificate_Type
FROM citizen c
CROSS JOIN certificate_type ct;
SELECT
    A.full_name AS citizen_1,
    B.full_name AS citizen_2,
    A.village AS village_name
FROM citizen A
INNER JOIN citizen B
    ON A.village = B.village
    AND A.citizen_id < B.citizen_id;