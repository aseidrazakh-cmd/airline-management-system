-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Part 5: CASE, UPDATE, DELETE (32-41)
-- =====================================================

-- 32. Билеттерді бағасына қарай категорияға бөлу

SELECT
    ticket_number,
    ticket_price,
    CASE
        WHEN ticket_price < 50000 THEN 'Budget'
        WHEN ticket_price <= 100000 THEN 'Standard'
        ELSE 'Premium'
    END AS price_category
FROM tickets;


-- 33. Багажды салмағына қарай категорияға бөлу

SELECT
    ticket_id,
    weight_kg,
    CASE
        WHEN weight_kg <= 10 THEN 'Light'
        WHEN weight_kg <= 23 THEN 'Standard'
        ELSE 'Overweight'
    END AS baggage_category
FROM baggage;


-- 34. Жолаушыларды жасына қарай топтастыру

SELECT
    first_name,
    last_name,
    EXTRACT(YEAR FROM AGE(birth_date)) AS age,
    CASE
        WHEN AGE(birth_date) < INTERVAL '18 years'
            THEN 'Child'
        WHEN AGE(birth_date) < INTERVAL '60 years'
            THEN 'Adult'
        ELSE 'Senior'
    END AS age_category
FROM passengers;


-- 35. Төлем статусын қазақша көрсету

SELECT
    payment_id,
    status,
    CASE
        WHEN status = 'Completed' THEN 'Төленді'
        WHEN status = 'Pending' THEN 'Күтуде'
        WHEN status = 'Refunded' THEN 'Қайтарылды'
        WHEN status = 'Failed' THEN 'Сәтсіз'
        ELSE 'Басқа статус'
    END AS status_kz
FROM payments;


-- 36. Билет бағасын 5 пайызға көтеру

BEGIN;

UPDATE tickets
SET ticket_price = ROUND(ticket_price * 1.05, 2)
WHERE ticket_id = 1
RETURNING ticket_id, ticket_number, ticket_price;

ROLLBACK;


-- 37. Жолаушының электрондық поштасын өзгерту

BEGIN;

UPDATE passengers
SET email = 'updated@example.com'
WHERE passenger_id = 1
RETURNING passenger_id, first_name, email;

ROLLBACK;


-- 38. Жолаушының телефон нөмірін өзгерту

BEGIN;

UPDATE passengers
SET phone = '+77001234567'
WHERE passenger_id = 2
RETURNING passenger_id, first_name, phone;

ROLLBACK;


-- 39. Багаж салмағын өзгерту

BEGIN;

UPDATE baggage
SET weight_kg = 25
WHERE baggage_id = 1
RETURNING baggage_id, weight_kg;

ROLLBACK;


-- 40. Багаж жазбасын жою

BEGIN;

DELETE FROM baggage
WHERE baggage_id = 1
RETURNING *;

ROLLBACK;


-- 41. Қайтарылған төлем туралы жазбаны жою

BEGIN;

DELETE FROM refunds
WHERE refund_id = 1
RETURNING *;

ROLLBACK;