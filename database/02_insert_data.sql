-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Test data generation

BEGIN;

-- 1. 300 жолаушы

INSERT INTO passengers (
    first_name, last_name, birth_date,
    gender, passport_number, nationality,
    email, phone, registration_date
)
SELECT
    (ARRAY['Amina','Aruzhan','Alikhan','Nurasyl',
    'Daulet','Banu','Aigerim','Dias','Ayan','Dana'])
    [1 + (i % 10)],
    (ARRAY['Saparov','Amanov','Karimov',
    'Omarov','Aliyev','Asanov'])
    [1 + (i % 6)],
    DATE '1970-01-01' + (i * 61 % 18000),
    CASE WHEN i % 2 = 0 THEN 'Female'
         ELSE 'Male' END,
    'N' || LPAD(i::TEXT, 8, '0'),
    'Kazakhstan',
    'passenger' || i || '@example.com',
    '+7700' || LPAD(i::TEXT, 7, '0'),
    DATE '2025-01-01' + (i % 365)
FROM generate_series(1, 300) AS i;


-- 2. 20 әуежай

INSERT INTO airports (
    airport_name, iata_code, city,
    country, timezone, terminal_count
)
VALUES
('Almaty International Airport','ALA','Almaty','Kazakhstan','Asia/Almaty',2),
('Nursultan Nazarbayev Airport','NQZ','Astana','Kazakhstan','Asia/Almaty',2),
('Shymkent Airport','CIT','Shymkent','Kazakhstan','Asia/Almaty',1),
('Aktau Airport','SCO','Aktau','Kazakhstan','Asia/Aqtau',1),
('Atyrau Airport','GUW','Atyrau','Kazakhstan','Asia/Atyrau',1),
('Aktobe Airport','AKX','Aktobe','Kazakhstan','Asia/Aqtobe',1),
('Karaganda Airport','KGF','Karaganda','Kazakhstan','Asia/Almaty',1),
('Turkistan Airport','HSA','Turkistan','Kazakhstan','Asia/Almaty',1),
('Dubai International Airport','DXB','Dubai','UAE','Asia/Dubai',3),
('Istanbul Airport','IST','Istanbul','Turkey','Europe/Istanbul',1),
('Heathrow Airport','LHR','London','UK','Europe/London',4),
('Charles de Gaulle Airport','CDG','Paris','France','Europe/Paris',3),
('Frankfurt Airport','FRA','Frankfurt','Germany','Europe/Berlin',2),
('Incheon Airport','ICN','Seoul','South Korea','Asia/Seoul',2),
('Narita Airport','NRT','Tokyo','Japan','Asia/Tokyo',3),
('Tashkent Airport','TAS','Tashkent','Uzbekistan','Asia/Tashkent',2),
('Manas Airport','FRU','Bishkek','Kyrgyzstan','Asia/Bishkek',1),
('Hamad Airport','DOH','Doha','Qatar','Asia/Qatar',1),
('Suvarnabhumi Airport','BKK','Bangkok','Thailand','Asia/Bangkok',1),
('Changi Airport','SIN','Singapore','Singapore','Asia/Singapore',4);


-- 3. 30 ұшу бағыты

INSERT INTO routes (
    departure_airport_id, arrival_airport_id,
    distance_km, duration_minutes,
    base_price, is_active
)
SELECT
    1,
    i,
    500 + i * 320,
    60 + i * 25,
    15000 + i * 8500,
    TRUE
FROM generate_series(2, 20) AS i;

INSERT INTO routes (
    departure_airport_id, arrival_airport_id,
    distance_km, duration_minutes,
    base_price, is_active
)
SELECT
    i,
    1,
    500 + i * 320,
    60 + i * 25,
    15000 + i * 8500,
    TRUE
FROM generate_series(2, 12) AS i;


-- 4. 10 ұшақ моделі

INSERT INTO aircraft_models (
    manufacturer, model_name, seat_capacity,
    max_range_km, max_speed_kmh, fuel_type
)
VALUES
('Airbus','A320',180,6100,840,'Jet A-1'),
('Airbus','A321',220,7400,870,'Jet A-1'),
('Airbus','A319',156,6900,830,'Jet A-1'),
('Airbus','A330',250,11750,870,'Jet A-1'),
('Airbus','A350',300,15000,900,'Jet A-1'),
('Boeing','737-800',189,5765,840,'Jet A-1'),
('Boeing','737 MAX 8',178,6570,839,'Jet A-1'),
('Boeing','777-300ER',350,13650,905,'Jet A-1'),
('Boeing','787-9',290,14140,903,'Jet A-1'),
('Embraer','E195-E2',146,4815,870,'Jet A-1');


-- 5. 30 ұшақ

INSERT INTO aircrafts (
    model_id, registration_number,
    manufacture_year, purchase_date,
    status, last_maintenance
)
SELECT
    1 + (i - 1) % 10,
    'UP-SQ' || LPAD(i::TEXT, 3, '0'),
    2010 + i % 15,
    DATE '2025-01-01' + i,
    CASE WHEN i % 10 = 0
         THEN 'Maintenance'
         ELSE 'Active' END,
    DATE '2026-01-01' + i
FROM generate_series(1, 30) AS i;


-- 6. 500 рейс

INSERT INTO flights (
    flight_number, route_id, aircraft_id,
    departure_time, arrival_time,
    status, gate
)
SELECT
    'SQ' || LPAD(i::TEXT, 4, '0'),
    r.route_id,
    a.aircraft_id,
    TIMESTAMPTZ '2026-01-01 08:00:00+05'
        + i * INTERVAL '8 hours',
    TIMESTAMPTZ '2026-01-01 08:00:00+05'
        + i * INTERVAL '8 hours'
        + r.duration_minutes * INTERVAL '1 minute',
    CASE
        WHEN i % 10 = 0 THEN 'Cancelled'
        WHEN i % 7 = 0 THEN 'Delayed'
        WHEN i % 5 = 0 THEN 'Scheduled'
        ELSE 'Completed'
    END,
    'A' || (1 + i % 20)
FROM generate_series(1, 500) AS i
JOIN routes r ON r.route_id = 1 + (i - 1) % 30
JOIN aircrafts a ON a.aircraft_id = 1 + (i - 1) % 29;


-- 7. 50 ұшқыш

INSERT INTO pilots (
    first_name, last_name, license_number,
    experience_years, flight_hours,
    hire_date, salary, status
)
SELECT
    'Pilot' || i,
    'Surname' || i,
    'LIC-' || LPAD(i::TEXT, 5, '0'),
    3 + i % 25,
    1000 + i * 250,
    DATE '2015-01-01' + i * 30,
    600000 + i * 15000,
    'Active'
FROM generate_series(1, 50) AS i;


-- 8. 100 экипаж мүшесі

INSERT INTO crew_members (
    first_name, last_name, position,
    email, phone, hire_date, salary, status
)
SELECT
    'Crew' || i,
    'Surname' || i,
    CASE
        WHEN i % 5 = 0 THEN 'Senior Flight Attendant'
        ELSE 'Flight Attendant'
    END,
    'crew' || i || '@example.com',
    '+7701' || LPAD(i::TEXT, 7, '0'),
    DATE '2020-01-01' + i * 10,
    250000 + i * 3000,
    'Active'
FROM generate_series(1, 100) AS i;


-- 9. 2000 экипаж тағайындауы

INSERT INTO flight_crew (
    flight_id, pilot_id, role, assigned_date
)
SELECT
    f.flight_id,
    1 + (f.flight_id + n * 7) % 50,
    CASE WHEN n = 1 THEN 'Captain'
         ELSE 'Co-Pilot' END,
    f.departure_time::DATE - 7
FROM flights f
CROSS JOIN generate_series(1, 2) AS n;

INSERT INTO flight_crew (
    flight_id, crew_id, role, assigned_date
)
SELECT
    f.flight_id,
    1 + (f.flight_id + n * 11) % 100,
    'Flight Attendant',
    f.departure_time::DATE - 7
FROM flights f
CROSS JOIN generate_series(1, 2) AS n;


-- 10. Ұшақтағы орындар

INSERT INTO seats (
    aircraft_id, seat_number,
    seat_class, seat_type, extra_legroom
)
SELECT
    a.aircraft_id,
    ((i - 1) / 6 + 1)::TEXT
        || CHR(65 + (i - 1) % 6),
    CASE
        WHEN i <= 6 THEN 'First'
        WHEN i <= 24 THEN 'Business'
        ELSE 'Economy'
    END,
    CASE
        WHEN (i - 1) % 6 IN (0, 5) THEN 'Window'
        WHEN (i - 1) % 6 IN (1, 4) THEN 'Middle'
        ELSE 'Aisle'
    END,
    i <= 24
FROM aircrafts a
JOIN aircraft_models m ON a.model_id = m.model_id
CROSS JOIN LATERAL
    generate_series(1, m.seat_capacity) AS i;


-- 11. 1500 билет

WITH seat_list AS (
    SELECT
        seat_id,
        aircraft_id,
        ROW_NUMBER() OVER (
            PARTITION BY aircraft_id
            ORDER BY seat_id
        ) AS seat_position
    FROM seats
)
INSERT INTO tickets (
    ticket_number, passenger_id, flight_id,
    aircraft_id, seat_id, booking_date,
    ticket_price, status, booking_reference
)
SELECT
    'TKT-' || LPAD(
        ((f.flight_id - 1) * 3 + n)::TEXT, 7, '0'
    ),
    1 + (f.flight_id * 3 + n) % 300,
    f.flight_id,
    f.aircraft_id,
    s.seat_id,
    f.departure_time - INTERVAL '14 days',
    r.base_price * (1 + n * 0.15),
    CASE
        WHEN f.status = 'Cancelled' THEN 'Cancelled'
        WHEN f.status = 'Completed' THEN 'Used'
        ELSE 'Booked'
    END,
    'BK' || LPAD(
        ((f.flight_id - 1) * 3 + n)::TEXT, 6, '0'
    )
FROM flights f
JOIN routes r ON f.route_id = r.route_id
CROSS JOIN generate_series(1, 3) AS n
JOIN seat_list s
    ON s.aircraft_id = f.aircraft_id
    AND s.seat_position = 24 + n;


-- 12. 1000 багаж

INSERT INTO baggage (
    ticket_id, baggage_tag, weight_kg,
    baggage_type, extra_fee,
    status, registered_at
)
SELECT
    ticket_id,
    'BAG-' || LPAD(ticket_id::TEXT, 7, '0'),
    5 + ticket_id % 30,
    CASE
        WHEN ticket_id % 3 = 0 THEN 'Hand'
        ELSE 'Checked'
    END,
    CASE
        WHEN 5 + ticket_id % 30 > 23
        THEN 5000
        ELSE 0
    END,
    'Registered',
    booking_date + INTERVAL '1 day'
FROM tickets
WHERE status <> 'Cancelled'
ORDER BY ticket_id
LIMIT 1000;


-- 13. 700 төлем

INSERT INTO payments (
    ticket_id, amount, payment_method,
    payment_date, currency,
    status, transaction_reference
)
SELECT
    ticket_id,
    ticket_price,
    CASE
        WHEN ticket_id % 4 = 0 THEN 'Cash'
        WHEN ticket_id % 4 = 1 THEN 'Card'
        WHEN ticket_id % 4 = 2 THEN 'Kaspi'
        ELSE 'Bank Transfer'
    END,
    booking_date + INTERVAL '1 hour',
    'KZT',
    CASE
        WHEN status = 'Cancelled' THEN 'Refunded'
        ELSE 'Completed'
    END,
    'TRX-' || LPAD(ticket_id::TEXT, 8, '0')
FROM tickets
ORDER BY
    CASE WHEN status = 'Cancelled' THEN 0 ELSE 1 END,
    ticket_id
LIMIT 700;


-- 14. 1000 рейс статусының тарихы

INSERT INTO flight_status_history (
    flight_id, old_status, new_status,
    changed_at, reason, changed_by
)
SELECT
    flight_id,
    NULL,
    'Scheduled',
    departure_time - INTERVAL '30 days',
    'Flight created',
    'System'
FROM flights;

INSERT INTO flight_status_history (
    flight_id, old_status, new_status,
    changed_at, reason, changed_by
)
SELECT
    flight_id,
    'Scheduled',
    status,
    departure_time,
    CASE
        WHEN status = 'Cancelled' THEN 'Operational reasons'
        WHEN status = 'Delayed' THEN 'Weather conditions'
        ELSE 'Flight status updated'
    END,
    'Administrator'
FROM flights;


-- 15. 100 билет қайтарымы

INSERT INTO refunds (
    payment_id, refund_amount,
    refund_date, reason, status,
    refund_method
)
SELECT
    payment_id,
    amount,
    payment_date + INTERVAL '2 days',
    'Flight cancellation',
    'Completed',
    payment_method
FROM payments
WHERE status = 'Refunded'
ORDER BY payment_id
LIMIT 100;

-- Қайтарылған билеттердің статусын жаңарту

UPDATE tickets
SET status = 'Refunded'
WHERE ticket_id IN (
    SELECT p.ticket_id
    FROM payments p
    JOIN refunds r
        ON p.payment_id = r.payment_id
);

COMMIT;


-- Барлық кестелердегі жазбалар санын тексеру

SELECT 'passengers' AS table_name, COUNT(*) AS total FROM passengers
UNION ALL
SELECT 'airports', COUNT(*) FROM airports
UNION ALL
SELECT 'routes', COUNT(*) FROM routes
UNION ALL
SELECT 'aircraft_models', COUNT(*) FROM aircraft_models
UNION ALL
SELECT 'aircrafts', COUNT(*) FROM aircrafts
UNION ALL
SELECT 'flights', COUNT(*) FROM flights
UNION ALL
SELECT 'pilots', COUNT(*) FROM pilots
UNION ALL
SELECT 'crew_members', COUNT(*) FROM crew_members
UNION ALL
SELECT 'flight_crew', COUNT(*) FROM flight_crew
UNION ALL
SELECT 'seats', COUNT(*) FROM seats
UNION ALL
SELECT 'tickets', COUNT(*) FROM tickets
UNION ALL
SELECT 'baggage', COUNT(*) FROM baggage
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'flight_status_history', COUNT(*) FROM flight_status_history
UNION ALL
SELECT 'refunds', COUNT(*) FROM refunds;