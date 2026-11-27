-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Part 4: JOIN Queries (24-31)
-- =====================================================

-- 24. Жолаушылар және олардың билеттері

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    t.ticket_number,
    t.ticket_price
FROM passengers p
INNER JOIN tickets t
    ON p.passenger_id = t.passenger_id;


-- 25. Билеттер және рейстер туралы ақпарат

SELECT
    t.ticket_number,
    t.ticket_price,
    f.flight_id,
    f.departure_time,
    f.status AS flight_status
FROM tickets t
INNER JOIN flights f
    ON t.flight_id = f.flight_id;


-- 26. Барлық жолаушылар және олардың билет саны

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    COUNT(t.ticket_id) AS ticket_count
FROM passengers p
LEFT JOIN tickets t
    ON p.passenger_id = t.passenger_id
GROUP BY p.passenger_id, p.first_name, p.last_name
ORDER BY ticket_count DESC;


-- 27. Билеттер және багаж туралы ақпарат

SELECT
    t.ticket_number,
    t.ticket_price,
    b.weight_kg
FROM tickets t
INNER JOIN baggage b
    ON t.ticket_id = b.ticket_id;


-- 28. Билеттер және төлемдер

SELECT
    t.ticket_number,
    t.ticket_price,
    p.payment_date,
    p.currency,
    p.status AS payment_status
FROM tickets t
INNER JOIN payments p
    ON t.ticket_id = p.ticket_id;


-- 29. Жолаушы, билет және рейс туралы ақпарат

SELECT
    CONCAT(p.first_name, ' ', p.last_name) AS full_name,
    t.ticket_number,
    t.ticket_price,
    f.flight_id,
    f.departure_time
FROM passengers p
INNER JOIN tickets t
    ON p.passenger_id = t.passenger_id
INNER JOIN flights f
    ON t.flight_id = f.flight_id;


-- 30. Барлық рейстер және олардың билет саны

SELECT
    f.flight_id,
    f.departure_time,
    f.status,
    COUNT(t.ticket_id) AS total_tickets
FROM flights f
LEFT JOIN tickets t
    ON f.flight_id = t.flight_id
GROUP BY f.flight_id, f.departure_time, f.status
ORDER BY total_tickets DESC;


-- 31. Билет сатып алмаған жолаушылар

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name
FROM passengers p
LEFT JOIN tickets t
    ON p.passenger_id = t.passenger_id
WHERE t.ticket_id IS NULL;