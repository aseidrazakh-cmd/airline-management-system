-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Part 2: Filtering Queries (6-13)
-- =====================================================

-- 6. Қазақстандық жолаушыларды шығару

SELECT *
FROM passengers
WHERE nationality = 'Kazakhstan';


-- 7. Бағасы 20000 мен 100000 аралығындағы билеттер

SELECT ticket_number, ticket_price, status
FROM tickets
WHERE ticket_price BETWEEN 20000 AND 100000
ORDER BY ticket_price;


-- 8. А әрпінен басталатын жолаушылар

SELECT passenger_id, first_name, last_name
FROM passengers
WHERE first_name LIKE 'A%';


-- 9. Қазақстан және Түркия әуежайлары

SELECT airport_name, city, country
FROM airports
WHERE country IN ('Kazakhstan', 'Turkey');


-- 10. Бағасы 100000 теңгеден жоғары билеттер

SELECT ticket_number, ticket_price, status
FROM tickets
WHERE ticket_price > 100000
ORDER BY ticket_price DESC;


-- 11. Қазақстандық әйел жолаушылар

SELECT first_name, last_name, gender, nationality
FROM passengers
WHERE gender = 'Female'
AND nationality = 'Kazakhstan';


-- 12. Белгілі қалалардағы әуежайлар

SELECT airport_name, iata_code, city
FROM airports
WHERE city = 'Almaty'
OR city = 'Astana';


-- 13. Салмағы 20 кг-нан жоғары багаждар

SELECT *
FROM baggage
WHERE weight_kg > 20
ORDER BY weight_kg DESC;