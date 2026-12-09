use gram_panchayatdb;
show tables;
select*from citizen;
select*from certificate_type;
select*from certificate_application;
select*from panchayat_office;
set autocommit=0;
select @@autocommit;
start transaction;
update certificate_application
set application_status="under review"
where application_id=1001;
select*from certificate_application
where application_id=1001;
commit;
update certificate_application
set application_status="approved"
where application_id=1002;
select*from certificate_application
where application_id=1002;
commit;
select*from certificate_application
where application_id=1002;
START TRANSACTION;
UPDATE Certificate_Application
SET application_status = 'Rejected'
WHERE application_id = 1003;
ROLLBACK;
SELECT *
FROM Certificate_Application
WHERE application_id = 1003;
START TRANSACTION;
INSERT INTO Certificate_Application
(application_id, citizen_id, certificate_name,
 application_date, purpose, application_status,
 fee_paid, reference_number)
VALUES
(1007, 101, 'Residence Certificate',
 '2026-09-28', 'Testing Transaction',
 'Submitted', 30.00, 'GP20260007');
SELECT *
FROM Certificate_Application
WHERE application_id = 1007;
ROLLBACK;
START TRANSACTION;
DELETE FROM Certificate_Application
WHERE application_id = 1006;
SELECT *
FROM Certificate_Application
WHERE application_id = 1006;
ROLLBACK;
START TRANSACTION;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1003;
UPDATE Certificate_Application
SET application_status = 'Under Review'
WHERE application_id = 1004;
COMMIT;
SELECT *
FROM Certificate_Application
WHERE application_id IN (1003,1004);
START TRANSACTION;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1001;
SAVEPOINT sp1;
UPDATE Certificate_Application
SET application_status = 'Rejected'
WHERE application_id = 1002;
ROLLBACK TO sp1;
SELECT *
FROM Certificate_Application
WHERE application_id IN (1001,1002);
COMMIT;
START TRANSACTION;
INSERT INTO Certificate_Application
(application_id, citizen_id, certificate_name,
 application_date, purpose, application_status,
 fee_paid, reference_number)
VALUES
(1008, 102, 'Birth Record Request',
 '2026-09-28', 'Savepoint Test',
 'Submitted', 20.00, 'GP20260008');
SAVEPOINT sp2;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1008;
ROLLBACK TO sp2;
SELECT *
FROM Certificate_Application
WHERE application_id = 1008;
COMMIT;
SELECT *
FROM Certificate_Application
WHERE application_id = 1008;
START TRANSACTION;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1001;
SAVEPOINT sp1;
UPDATE Certificate_Application
SET application_status = 'Rejected'
WHERE application_id = 1002;
SAVEPOINT sp2;
UPDATE Certificate_Application
SET application_status = 'Under Review'
WHERE application_id = 1003;
ROLLBACK TO sp1;
SELECT *
FROM Certificate_Application
WHERE application_id IN (1001,1002,1003);
 COMMIT;
 START TRANSACTION;
INSERT INTO Certificate_Application
(application_id, citizen_id, certificate_name,
 application_date, purpose, application_status,
 fee_paid, reference_number)
VALUES
(1009, 103, 'Residence Certificate',
 '2026-09-28', 'Savepoint Test',
 'Submitted', 30.00, 'GP20260009');
SAVEPOINT sp3;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1009;
DELETE FROM Certificate_Application
WHERE application_id = 1008;
ROLLBACK TO sp3;
SELECT *
FROM Certificate_Application
WHERE application_id IN (1008,1009);
COMMIT;

START TRANSACTION;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1001;
SAVEPOINT sp4;
UPDATE Certificate_Application
SET application_status = 'Rejected'
WHERE application_id = 1002;
RELEASE SAVEPOINT sp4;
COMMIT;

START TRANSACTION;
UPDATE Certificate_Application
SET application_status = 'Approved'
WHERE application_id = 1001;
SAVEPOINT sp5;
UPDATE Certificate_Application
SET application_status = 'Rejected'
WHERE application_id = 1002;
ROLLBACK TO sp5;
SELECT *
FROM Certificate_Application
WHERE application_id IN (1001,1002);
COMMIT;
CREATE USER 'clerk1'@'localhost'
IDENTIFIED BY 'Clerk@123';
SELECT User, Host
FROM MySQL.user
WHERE User = 'clerk1';
GRANT SELECT
ON gram_panchayatdb.Certificate_Application
TO 'clerk1'@'localhost';
SHOW GRANTS FOR 'clerk1'@'localhost';
GRANT INSERT
ON gram_panchayatdb.Certificate_Application
TO 'clerk1'@'localhost';
SHOW GRANTS FOR 'clerk1'@'localhost';
INSERT INTO Certificate_Application
(application_id, citizen_id, certificate_name,
 application_date, purpose, application_status,
 fee_paid, reference_number)
VALUES
(1010,101,'Residence Certificate',
'2026-09-28','DCL Test','Submitted',
30.00,'GP20260010');
select *from certificate_application
where application_id=1010;
update certificate_application
set application_status='approved'
where application_id=1001;



