DELIMITER //
CREATE PROCEDURE display_citizen()
BEGIN
    SELECT citizen_id, full_name
    FROM Citizen
    WHERE citizen_id = 101;
END //
DELIMITER ;
CALL display_citizen();

DELIMITER //
CREATE PROCEDURE display_details(IN p_id INT)
BEGIN
    SELECT citizen_id, full_name
    FROM Citizen
    WHERE citizen_id = p_id;
END //
DELIMITER ;
CALL display_details(102);
DELIMITER //
CREATE PROCEDURE check_status(IN p_status VARCHAR(30))
BEGIN
    IF p_status = 'Approved' THEN
        SELECT 'Certificate Approved' AS Message;

    ELSEIF p_status = 'Pending' THEN
        SELECT 'Application Under Processing' AS Message;

    ELSEIF p_status = 'Rejected' THEN
        SELECT 'Application Rejected' AS Message;

    ELSE
        SELECT 'Invalid Status' AS Message;
    END IF;
END //
DELIMITER ;
CALL check_status('Approved');

DELIMITER //
CREATE FUNCTION get_status(p_id INT)
RETURNS VARCHAR(30)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_status VARCHAR(30);

    SELECT application_status
    INTO v_status
    FROM Certificate_Application
    WHERE application_id = p_id;

    RETURN v_status;
END //
DELIMITER ;
SELECT get_status(1004);

DELIMITER //
CREATE PROCEDURE display_numbers()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 5 DO
        SELECT i;
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;
CALL display_numbers();

DELIMITER //
CREATE PROCEDURE classify_application(IN p_id INT)
BEGIN
    DECLARE v_status VARCHAR(30);

    SELECT application_status
    INTO v_status
    FROM Certificate_Application
    WHERE application_id = p_id;

    IF v_status = 'Approved' THEN
        SELECT 'Certificate Ready' AS Message;

    ELSEIF v_status = 'Submitted' OR v_status = 'Under Review' THEN
        SELECT 'Verification/Processing Required' AS Message;

    ELSEIF v_status = 'Rejected' THEN
        SELECT 'Application Rejected' AS Message;

    ELSE
        SELECT 'Unknown Status' AS Message;
    END IF;
END //
DELIMITER ;
CALL classify_application(1001);

DELIMITER //
CREATE FUNCTION application_count(p_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_count INT;

    SELECT COUNT(*)
    INTO v_count
    FROM Certificate_Application
    WHERE citizen_id = p_id;

    RETURN v_count;
END //

DELIMITER ;
SELECT full_name,
       application_count(citizen_id) AS Number_of_Applications
FROM Citizen;

DELIMITER //
CREATE PROCEDURE pending_applications()
BEGIN
    DECLARE done INT DEFAULT 0;

    DECLARE v_id INT;
    DECLARE v_cid INT;
    DECLARE v_status VARCHAR(30);

    DECLARE c1 CURSOR FOR
        SELECT application_id, citizen_id, application_status
        FROM Certificate_Application
        WHERE application_status IN ('Submitted', 'Under Review');

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    OPEN c1;

    read_loop: LOOP

        FETCH c1 INTO v_id, v_cid, v_status;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT v_id AS Application_ID,
               v_cid AS Citizen_ID,
               v_status AS Application_Status;

    END LOOP;

    CLOSE c1;
END //

DELIMITER ;
CALL pending_applications();

DELIMITER //
CREATE PROCEDURE check_application(IN p_id INT)
BEGIN
    DECLARE v_status VARCHAR(30);
    DECLARE done INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    SELECT application_status
    INTO v_status
    FROM Certificate_Application
    WHERE application_id = p_id;

    IF done = 1 THEN
        SELECT 'Application not found' AS Message;

    ELSE
        SELECT p_id AS Application_ID,
               v_status AS Application_Status;
    END IF;

END //

DELIMITER ;
CALL check_application(1001);
