USE financial4_182;
-- Task 1. -> History of granted loans
SELECT
       EXTRACT(YEAR from l.date) YEAR,
       EXTRACT(QUARTER from l.date) quarter,
       EXTRACT(MONTH from l.date) month,
       SUM(l.amount) total_amount,
       AVG(l.amount) average_loan_amount,
       COUNT(l.loan_id) total_number_of_given_loans
FROM loan l
GROUP BY YEAR, quarter, month
WITH ROLLUP ;

-- Task 2. -> Loan status
SELECT l.status, COUNT(l.status)
FROM loan l
GROUP BY l.status;
-- Statusi A i C oznacavaju kredite sa urednom otplatom.
-- Statusi B i D oznacavaju kredite sa problemima u otplati.

-- Task 3. -> Analysis of accounts
SELECT l.account_id,
       COUNT(l.loan_id) number_of_given_loans,
       SUM(l.amount) amount_of_given_loans,
       AVG(l.amount) average_loan_amount
FROM loan l
WHERE l.status IN ('A', 'C')
GROUP BY l.account_id
ORDER BY number_of_given_loans DESC,
         amount_of_given_loans DESC ;

-- Task 4. -> Fully paid loans
SELECT
    c.gender,
    SUM(l.amount) balance_of_repaid_loans
FROM loan l
INNER JOIN account a USING (account_id)
INNER JOIN disp d USING (account_id)
INNER JOIN client c USING (client_id)
WHERE l.status IN ('A','C')
AND d.type = 'OWNER'
GROUP BY c.gender
WITH ROLLUP ;
SELECT SUM(l.amount) AS total_repaid_loans
FROM loan l
WHERE status IN ('A', 'C');

-- Task 5. -> Client analysis - part 1
SELECT
    c.gender,
    COUNT(l.loan_id) ukupan_broj_pozajmica,
    AVG(2024-YEAR(c.birth_date)) prosecna_godina_klijenta
FROM loan l
INNER JOIN disp d USING (account_id)
INNER JOIN account a USING (account_id)
INNER JOIN client c USING (client_id)
WHERE l.status IN ('A','C')
AND d.type = 'OWNER'
GROUP BY c.gender;

-- Task 6. -> Client analysis - part 2
SELECT  c.district_id,
        COUNT(DISTINCT c.client_id) broj_klijenata,
        COUNT(l.loan_id) broj_pozajmica,
        SUM(l.amount) ukupan_iznos
FROM loan l
INNER JOIN disp d USING (account_id)
INNER JOIN account a USING (account_id)
INNER JOIN client c USING (client_id)
WHERE l.status IN ('A','C')
AND d.type = 'OWNER'
GROUP BY c.district_id
ORDER BY broj_pozajmica DESC;
SELECT  c.district_id,
        COUNT(DISTINCT c.client_id) broj_klijenata,
        COUNT(l.loan_id) broj_pozajmica,
        SUM(l.amount) ukupan_iznos
FROM loan l
INNER JOIN disp d USING (account_id)
INNER JOIN account a USING (account_id)
INNER JOIN client c USING (client_id)
WHERE l.status IN ('A','C')
AND d.type = 'OWNER'
GROUP BY c.district_id
ORDER BY ukupan_iznos DESC;

-- Task 7. -> Client analysis - part 3
SELECT c.district_id,
       COUNT(DISTINCT c.client_id)  customer_amount,
       SUM(l.amount)  loans_given_amount,
       COUNT(l.loan_id)  loans_given_count,
       SUM(l.amount) /
       SUM(SUM(l.amount)) OVER () AS amount_share
FROM client c
INNER JOIN disp d USING (client_id)
LEFT JOIN loan l ON d.account_id = l.account_id
                AND l.status IN ('A', 'C')
WHERE d.type = 'OWNER'
GROUP BY c.district_id;

-- Task 8. -> Selection - part 1
SELECT
    c.client_id,
    SUM(l.amount) ukupan_iznos,
    SUM(l.amount - l.payments) balance,
    COUNT(l.loan_id) ukupno_pozajmica,
    EXTRACT(YEAR from birth_date) godina_rodjenja
FROM client c
INNER JOIN disp d USING (client_id)
INNER JOIN account a USING (account_id)
INNER JOIN loan l USING (account_id)
WHERE YEAR(c.birth_date) > 1990
GROUP BY c.client_id, c.birth_date
HAVING balance > 1000 AND ukupno_pozajmica > 5;

-- Task 9. -> Selection - part 2
SELECT
    EXTRACT(YEAR from c.birth_date) godina_rodjenja
FROM client c
WHERE EXTRACT(YEAR from c.birth_date)>1990;
SELECT
    c.client_id,
    SUM(l.amount - l.payments) balance
FROM client c
INNER JOIN disp d USING (client_id)
INNER JOIN loan l USING (account_id)
GROUP BY client_id
HAVING SUM(l.amount - l.payments) > 1000;
SELECT c.client_id,
       COUNT(l.amount) broj_pozajmica
FROM client c
INNER JOIN disp d USING (client_id)
INNER JOIN loan l USING (account_id)
GROUP BY client_id
HAVING broj_pozajmica > 5;
-- Nijedan klijent ne ispunjava sva tri uslova.
-- Razlozi za prazan rezultat su:
-- 1. Nijedan klijent nije rodjen nakon 1990. godine.
-- 2. Nijedan klijent nema vise od 5 pozajmica.
-- Oba uslova nezavisno dovode do praznog rezultata.

-- Task 10. -> Expiring cards

CREATE TABLE IF NOT EXISTS cards_at_expiration (
    client_id INT,
    card_id INT,
    expiration_date DATE,
    client_address VARCHAR(255)
);

DROP PROCEDURE IF EXISTS cards_at_expiration;

DELIMITER $$

CREATE PROCEDURE cards_at_expiration(IN p_date DATE)
BEGIN

    DELETE FROM cards_at_expiration;

    INSERT INTO cards_at_expiration
        (client_id, card_id, expiration_date, client_address)

    SELECT c.client_id,
           crd.card_id,
           ADDDATE(crd.issued, INTERVAL 3 YEAR) AS expiration_date,
           dst.A3 AS client_address
    FROM card crd
    INNER JOIN disp d USING (disp_id)
    INNER JOIN client c USING (client_id)
    INNER JOIN district dst USING (district_id)
    WHERE ADDDATE(crd.issued, INTERVAL 3 YEAR)
        BETWEEN p_date AND ADDDATE(p_date, INTERVAL 7 DAY);

END $$

DELIMITER ;

CALL cards_at_expiration('2001-06-01');

SELECT *
FROM cards_at_expiration;

