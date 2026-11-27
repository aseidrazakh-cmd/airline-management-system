-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Part 3: Aggregation Queries (14-23)
-- =====================================================

-- 14. Жолаушылардың жалпы саны

SELECT COUNT(*) AS total_passengers
FROM passengers;


-- 15. Билеттердің жалпы саны

SELECT COUNT(*) AS total_tickets
FROM tickets;


-- 16. Барлық билеттердің жалпы құны

SELECT SUM(ticket_price) AS total_ticket_value
FROM tickets;


-- 17. Билеттердің орташа бағасы

SELECT ROUND(AVG(ticket_price), 2) AS average_price
FROM tickets;


-- 18. Ең арзан және ең қымбат билет

SELECT
    MIN(ticket_price) AS minimum_price,
    MAX(ticket_price) AS maximum_price
FROM tickets;


-- 19. Әр мемлекет бойынша жолаушылар саны

SELECT
    nationality,
    COUNT(*) AS passenger_count
FROM passengers
GROUP BY nationality
ORDER BY passenger_count DESC;


-- 20. Әр мемлекет бойынша әуежайлар саны

SELECT
    country,
    COUNT(*) AS airport_count
FROM airports
GROUP BY country
ORDER BY airport_count DESC;


-- 21. Рейстерді статусы бойынша топтастыру

SELECT
    status,
    COUNT(*) AS flight_count
FROM flights
GROUP BY status
ORDER BY flight_count DESC;


-- 22. Әр рейс бойынша билеттер саны және құны

SELECT
    flight_id,
    COUNT(*) AS ticket_count,
    SUM(ticket_price) AS total_ticket_value
FROM tickets
GROUP BY flight_id
ORDER BY total_ticket_value DESC;


-- 23. Екіден артық билеті бар жолаушылар

SELECT
    passenger_id,
    COUNT(*) AS ticket_count
FROM tickets
GROUP BY passenger_id
HAVING COUNT(*) > 2
ORDER BY ticket_count DESC;