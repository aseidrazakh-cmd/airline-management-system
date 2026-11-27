-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Part 6: Business Analysis (42-50)
-- =====================================================

-- 42. Ең көп билет сатып алған 10 жолаушы

SELECT
    p.passenger_id,
    CONCAT(p.first_name, ' ', p.last_name) AS full_name,
    COUNT(t.ticket_id) AS total_tickets,
    SUM(t.ticket_price) AS total_spent
FROM passengers p
INNER JOIN tickets t
    ON p.passenger_id = t.passenger_id
GROUP BY p.passenger_id, p.first_name, p.last_name
ORDER BY total_tickets DESC, total_spent DESC
LIMIT 10;


-- 43. Билеттерінің жалпы құны ең жоғары 10 рейс

SELECT
    f.flight_id,
    COUNT(t.ticket_id) AS total_tickets,
    SUM(t.ticket_price) AS total_ticket_value
FROM flights f
INNER JOIN tickets t
    ON f.flight_id = t.flight_id
GROUP BY f.flight_id
ORDER BY total_ticket_value DESC
LIMIT 10;


-- 44. Айлар бойынша төлемдер саны

SELECT
    TO_CHAR(payment_date, 'YYYY-MM') AS month,
    COUNT(*) AS total_payments
FROM payments
GROUP BY TO_CHAR(payment_date, 'YYYY-MM')
ORDER BY month;


-- 45. Ең танымал 10 ұшу бағыты

SELECT
    route_id,
    COUNT(*) AS total_flights
FROM flights
GROUP BY route_id
ORDER BY total_flights DESC
LIMIT 10;


-- 46. Билеттердің статус бойынша пайыздық көрсеткіші

SELECT
    status,
    COUNT(*) AS total_tickets,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM tickets), 2
    ) AS percentage
FROM tickets
GROUP BY status
ORDER BY percentage DESC;


-- 47. Орташа бағадан қымбат билеттер

SELECT
    ticket_number,
    ticket_price
FROM tickets
WHERE ticket_price > (
    SELECT AVG(ticket_price)
    FROM tickets
)
ORDER BY ticket_price DESC;


-- 48. Багаждың жалпы және орташа салмағы

SELECT
    COUNT(*) AS total_baggage,
    SUM(weight_kg) AS total_weight,
    ROUND(AVG(weight_kg), 2) AS average_weight,
    MAX(weight_kg) AS maximum_weight
FROM baggage;


-- 49. Төлемдердің статус бойынша статистикасы

SELECT
    status,
    COUNT(*) AS total_payments,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM payments), 2
    ) AS percentage
FROM payments
GROUP BY status
ORDER BY total_payments DESC;


-- 50. Компанияның жалпы статистикалық көрсеткіштері

SELECT
    (SELECT COUNT(*) FROM passengers)
        AS total_passengers,

    (SELECT COUNT(*) FROM airports)
        AS total_airports,

    (SELECT COUNT(*) FROM routes)
        AS total_routes,

    (SELECT COUNT(*) FROM aircrafts)
        AS total_aircrafts,

    (SELECT COUNT(*) FROM flights)
        AS total_flights,

    (SELECT COUNT(*) FROM tickets)
        AS total_tickets,

    (SELECT COUNT(*) FROM payments)
        AS total_payments,

    (SELECT COUNT(*) FROM refunds)
        AS total_refunds,

    (SELECT SUM(ticket_price) FROM tickets)
        AS total_ticket_value,

    (SELECT ROUND(AVG(ticket_price), 2) FROM tickets)
        AS average_ticket_price;