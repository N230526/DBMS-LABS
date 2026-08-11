USE gram_panchayatdb;
SHOW TABLES;
SELECT*FROM citizen;
SELECT*FROM Certificate_Type;
SELECT*FROM Certificate_Application;
SELECT*FROM Panchayat_Office;
SELECT UPPER(full_name) FROM Citizen;

SELECT LOWER(village_name) FROM Citizen;
SELECT full_name,LENGTH (full_name)
AS name_length
FROM citizen;
SELECT reference_number,
SUBSTRING(reference_number,1,4) AS first_four
FROM Certificate_Application;
SELECT CONCAT(full_name,' - ',village_name) AS Details
FROM Citizen;
SELECT REPLACE(Certificate_name,'Certificate','Cert.')
FROM Certificate_Type;
SELECT TRIM(certificate_name)
FROM Certificate_Type;
SELECT SUBSTRING_INDEX(full_name,' ',1) AS first_name
FROM Citizen;
SELECT CONCAT('Citizen : ',full_name,'  Village : ',village_name)
FROM Citizen;
SELECT *
FROM Certificate_Application
WHERE reference_number LIKE 'GP2026%';
SELECT application_fee,
ROUND(application_fee)
FROM Certificate_Type;
SELECT processing_days,
ABS(processing_days-10)
FROM Certificate_Type;
SELECT processing_days,
POWER(processing_days,2)
FROM Certificate_Type;
SELECT processing_days,
MOD(processing_days,3)
FROM Certificate_Type;
SELECT application_fee,
ROUND(application_fee,1)
FROM Certificate_Type;
SELECT application_fee,
CEIL(application_fee),
FLOOR(application_fee)
FROM Certificate_Type;
SELECT FLOOR(RAND()*100)+1 AS random_number;
SELECT processing_days,
SQRT(processing_days)
FROM Certificate_Type;
SELECT processing_days,
processing_days*2 AS double_days
FROM Certificate_Type;
SELECT curdate();
SELECT NOW();
SELECT YEAR(application_date)
FROM Certificate_Application;
SELECT MONTH(application_date)
FROM Certificate_Application;
SELECT DAY(application_date)
FROM Certificate_Application;
SELECT application_date,
DATE_ADD(application_date,INTERVAL 7 DAY)
FROM Certificate_Application;
SELECT application_date,
DATE_ADD(application_date,INTERVAL 30 DAY)
FROM Certificate_Application;
SELECT application_date,
DATE_SUB(application_date,INTERVAL 7 DAY)
FROM Certificate_Application;
SELECT application_date,
DATEDIFF(CURDATE(),application_date)
FROM Certificate_Application;
SELECT *
FROM Certificate_Application
WHERE YEAR(application_date)=YEAR(CURDATE());
SELECT CURDATE();
SELECT NOW();
SELECT YEAR(application_date)
FROM Certificate_Application;
SELECT MONTH(application_date)
FROM Certificate_Application;
SELECT DAY(application_date)
FROM Certificate_Application;
SELECT application_date,
DATE_ADD(application_date,INTERVAL 7 DAY)
FROM Certificate_Application;
SELECT application_date,
DATE_ADD(application_date,INTERVAL 30 DAY)
FROM Certificate_Application;
SELECT application_date,
DATE_SUB(application_date,INTERVAL 7 DAY)
FROM Certificate_Application;
SELECT application_date,
DATEDIFF(CURDATE(),application_date)
FROM Certificate_Application;
SELECT *
FROM Certificate_Application
WHERE YEAR(application_date)=YEAR(CURDATE());
SELECT CAST(application_fee AS SIGNED)
FROM Certificate_Type;
SELECT CAST(processing_days AS CHAR)
FROM Certificate_Type;
SELECT CAST(application_date AS DATETIME)
FROM Certificate_Application;
SELECT CAST(processing_days AS DECIMAL(8,2))
FROM Certificate_Type;
SELECT CAST(application_fee AS CHAR)
FROM Certificate_Type;
SELECT CAST(processing_days AS SIGNED)+10 AS total_days
FROM Certificate_Type;
