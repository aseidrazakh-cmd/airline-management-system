-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Constraints and Indexes
-- =====================================================

BEGIN;

-- 1. Жолаушының жынысын тексеру
ALTER TABLE passengers
ADD CONSTRAINT chk_passenger_gender
CHECK (gender IN ('Male', 'Female', 'Other'));

-- 2. Паспорт нөмірінің ұзындығын тексеру
ALTER TABLE passengers
ADD CONSTRAINT chk_passport_length
CHECK (LENGTH(passport_number) >= 8);

-- 3. Әуежай кодын тексеру
ALTER TABLE airports
ADD CONSTRAINT chk_iata_code
CHECK (iata_code ~ '^[A-Z]{3}$');

-- 4. Ұшқыштың жұмыс статусын тексеру
ALTER TABLE pilots
ADD CONSTRAINT chk_pilot_status
CHECK (status IN ('Active', 'Inactive', 'On Leave'));

-- 5. Экипаж мүшесінің статусын тексеру
ALTER TABLE crew_members
ADD CONSTRAINT chk_crew_status
CHECK (status IN ('Active', 'Inactive', 'On Leave'));

-- 6. Багаж салмағын тексеру
ALTER TABLE baggage
ADD CONSTRAINT chk_baggage_weight
CHECK (weight_kg <= 100);

-- 7. Төлем валютасын тексеру
ALTER TABLE payments
ADD CONSTRAINT chk_payment_currency
CHECK (currency IN ('KZT', 'USD', 'EUR'));

-- 8. Билет бағасын тексеру
ALTER TABLE tickets
ADD CONSTRAINT chk_ticket_min_price
CHECK (ticket_price >= 1000);

-- 9. Ұшақ шығарылған жылын тексеру
ALTER TABLE aircrafts
ADD CONSTRAINT chk_manufacture_year
CHECK (manufacture_year <= 2026);

-- 10. Қайтарым әдісін тексеру
ALTER TABLE refunds
ADD CONSTRAINT chk_refund_method
CHECK (
    refund_method IN (
        'Cash',
        'Card',
        'Kaspi',
        'Bank Transfer'
    )
);

-- =====================================================
-- INDEXES
-- =====================================================

-- 1. Жолаушының тегі бойынша іздеу
CREATE INDEX idx_passengers_last_name
ON passengers(last_name);

-- 2. Рейстің статусы бойынша іздеу
CREATE INDEX idx_flights_status
ON flights(status);

-- 3. Ұшу уақыты бойынша іздеу
CREATE INDEX idx_flights_departure
ON flights(departure_time);

-- 4. Ұшу бағыты бойынша іздеу
CREATE INDEX idx_flights_route
ON flights(route_id);

-- 5. Жолаушы билеттерін іздеу
CREATE INDEX idx_tickets_passenger
ON tickets(passenger_id);

-- 6. Рейс билеттерін іздеу
CREATE INDEX idx_tickets_flight
ON tickets(flight_id);

-- 7. Билет статусы бойынша іздеу
CREATE INDEX idx_tickets_status
ON tickets(status);

-- 8. Төлем күні бойынша іздеу
CREATE INDEX idx_payments_date
ON payments(payment_date);

-- 9. Төлем статусы бойынша іздеу
CREATE INDEX idx_payments_status
ON payments(status);

-- 10. Багажды билет бойынша іздеу
CREATE INDEX idx_baggage_ticket
ON baggage(ticket_id);

-- 11. Экипажды рейс бойынша іздеу
CREATE INDEX idx_flight_crew_flight
ON flight_crew(flight_id);

-- 12. Рейс статусының тарихын іздеу
CREATE INDEX idx_history_flight
ON flight_status_history(flight_id);

-- 13. Қайтарымдарды төлем бойынша іздеу
CREATE INDEX idx_refunds_payment
ON refunds(payment_id);

COMMIT;

-- =====================================================
-- VERIFICATION
-- =====================================================

-- Шектеулерді тексеру
SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
ORDER BY table_name, constraint_type;

-- Индекстерді тексеру
SELECT
    tablename,
    indexname
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;

-- Жаңадан қосылған шектеулер саны
SELECT COUNT(*) AS added_constraints
FROM information_schema.table_constraints
WHERE table_schema = 'public'
AND LEFT(constraint_name, 4) = 'chk_';

-- Жаңадан қосылған индекстер саны
SELECT COUNT(*) AS added_indexes
FROM pg_indexes
WHERE schemaname = 'public'
AND LEFT(indexname, 4) = 'idx_';