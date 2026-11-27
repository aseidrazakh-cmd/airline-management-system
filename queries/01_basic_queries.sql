-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Part 1: Basic Queries (1-5)
-- =====================================================

-- 1. Барлық жолаушыларды шығару

SELECT *
FROM passengers;


-- 2. Әуежайлардың атауы, коды және орналасқан қаласы

SELECT
    airport_name,
    iata_code,
    city,
    country
FROM airports;


-- 3. Жолаушылардың толық аты-жөнін шығару

SELECT
    passenger_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    passport_number,
    nationality
FROM passengers;


-- 4. Билет бағасын 10% жеңілдікпен есептеу

SELECT
    ticket_number,
    ticket_price AS original_price,
    ROUND(ticket_price * 0.10, 2) AS discount,
    ROUND(ticket_price * 0.90, 2) AS discounted_price
FROM tickets;


-- 5. Ең қымбат 10 билетті шығару

SELECT
    ticket_id,
    ticket_number,
    ticket_price,
    status
FROM tickets
ORDER BY ticket_price DESC
LIMIT 10;