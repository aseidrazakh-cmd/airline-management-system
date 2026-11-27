
-- =====================================================
-- CASE 21: AIRLINE MANAGEMENT SYSTEM
-- Company: SkyQazaq Airlines
-- Student: Seidrazakh Amina
-- Database: airline_management
-- DBMS: PostgreSQL 17
-- =====================================================

BEGIN;

-- 1. Жолаушылар
CREATE TABLE passengers (
    passenger_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    gender VARCHAR(10),
    passport_number VARCHAR(20) UNIQUE NOT NULL,
    nationality VARCHAR(50) DEFAULT 'Kazakhstan',
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    registration_date DATE DEFAULT CURRENT_DATE
);

-- 2. Әуежайлар
CREATE TABLE airports (
    airport_id SERIAL PRIMARY KEY,
    airport_name VARCHAR(150) NOT NULL,
    iata_code CHAR(3) UNIQUE NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    timezone VARCHAR(50) NOT NULL,
    terminal_count INTEGER CHECK (terminal_count > 0)
);

-- 3. Ұшу бағыттары
CREATE TABLE routes (
    route_id SERIAL PRIMARY KEY,
    departure_airport_id INTEGER NOT NULL
        REFERENCES airports(airport_id),
    arrival_airport_id INTEGER NOT NULL
        REFERENCES airports(airport_id),
    distance_km INTEGER NOT NULL CHECK (distance_km > 0),
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
    base_price NUMERIC(12,2) NOT NULL CHECK (base_price > 0),
    is_active BOOLEAN DEFAULT TRUE,
    UNIQUE (departure_airport_id, arrival_airport_id),
    CHECK (departure_airport_id <> arrival_airport_id)
);

-- 4. Ұшақ модельдері
CREATE TABLE aircraft_models (
    model_id SERIAL PRIMARY KEY,
    manufacturer VARCHAR(100) NOT NULL,
    model_name VARCHAR(100) UNIQUE NOT NULL,
    seat_capacity INTEGER NOT NULL CHECK (seat_capacity > 0),
    max_range_km INTEGER CHECK (max_range_km > 0),
    max_speed_kmh INTEGER CHECK (max_speed_kmh > 0),
    fuel_type VARCHAR(50) DEFAULT 'Jet A-1'
);

-- 5. Ұшақтар
CREATE TABLE aircrafts (
    aircraft_id SERIAL PRIMARY KEY,
    model_id INTEGER NOT NULL
        REFERENCES aircraft_models(model_id),
    registration_number VARCHAR(30) UNIQUE NOT NULL,
    manufacture_year INTEGER CHECK (manufacture_year >= 1980),
    purchase_date DATE,
    status VARCHAR(30) DEFAULT 'Active'
        CHECK (status IN ('Active', 'Maintenance', 'Inactive')),
    last_maintenance DATE
);

-- 6. Рейстер
CREATE TABLE flights (
    flight_id SERIAL PRIMARY KEY,
    flight_number VARCHAR(20) NOT NULL,
    route_id INTEGER NOT NULL
        REFERENCES routes(route_id),
    aircraft_id INTEGER NOT NULL
        REFERENCES aircrafts(aircraft_id),
    departure_time TIMESTAMPTZ NOT NULL,
    arrival_time TIMESTAMPTZ NOT NULL,
    actual_departure TIMESTAMPTZ,
    actual_arrival TIMESTAMPTZ,
    status VARCHAR(30) DEFAULT 'Scheduled'
        CHECK (status IN (
            'Scheduled', 'Boarding', 'Departed',
            'Completed', 'Delayed', 'Cancelled'
        )),
    gate VARCHAR(10),
    UNIQUE (flight_number, departure_time),
    UNIQUE (flight_id, aircraft_id),
    CHECK (arrival_time > departure_time),
    CHECK (actual_arrival IS NULL OR
           (actual_departure IS NOT NULL AND
            actual_arrival > actual_departure))
);

-- 7. Ұшқыштар
CREATE TABLE pilots (
    pilot_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    license_number VARCHAR(50) UNIQUE NOT NULL,
    experience_years INTEGER CHECK (experience_years >= 0),
    flight_hours INTEGER CHECK (flight_hours >= 0),
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) CHECK (salary > 0),
    status VARCHAR(20) DEFAULT 'Active'
);

-- 8. Экипаж мүшелері
CREATE TABLE crew_members (
    crew_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) CHECK (salary > 0),
    status VARCHAR(20) DEFAULT 'Active'
);

-- 9. Рейске тағайындалған экипаж
CREATE TABLE flight_crew (
    flight_crew_id SERIAL PRIMARY KEY,
    flight_id INTEGER NOT NULL
        REFERENCES flights(flight_id),
    pilot_id INTEGER REFERENCES pilots(pilot_id),
    crew_id INTEGER REFERENCES crew_members(crew_id),
    role VARCHAR(50) NOT NULL,
    assigned_date DATE DEFAULT CURRENT_DATE,
    UNIQUE (flight_id, pilot_id),
    UNIQUE (flight_id, crew_id),
    CHECK (
        (pilot_id IS NOT NULL AND crew_id IS NULL)
        OR
        (pilot_id IS NULL AND crew_id IS NOT NULL)
    )
);

-- 10. Ұшақтағы орындар
CREATE TABLE seats (
    seat_id SERIAL PRIMARY KEY,
    aircraft_id INTEGER NOT NULL
        REFERENCES aircrafts(aircraft_id),
    seat_number VARCHAR(10) NOT NULL,
    seat_class VARCHAR(20) NOT NULL
        CHECK (seat_class IN (
            'Economy', 'Business', 'First'
        )),
    seat_type VARCHAR(20)
        CHECK (seat_type IN ('Window', 'Middle', 'Aisle')),
    extra_legroom BOOLEAN DEFAULT FALSE,
    UNIQUE (aircraft_id, seat_number),
    UNIQUE (seat_id, aircraft_id)
);

-- 11. Билеттер
CREATE TABLE tickets (
    ticket_id SERIAL PRIMARY KEY,
    ticket_number VARCHAR(30) UNIQUE NOT NULL,
    passenger_id INTEGER NOT NULL
        REFERENCES passengers(passenger_id),
    flight_id INTEGER NOT NULL,
    aircraft_id INTEGER NOT NULL,
    seat_id INTEGER NOT NULL,
    booking_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    ticket_price NUMERIC(12,2) NOT NULL
        CHECK (ticket_price > 0),
    status VARCHAR(20) DEFAULT 'Booked'
        CHECK (status IN (
            'Booked', 'Paid', 'Checked-in',
            'Used', 'Cancelled', 'Refunded'
        )),
    booking_reference VARCHAR(20) NOT NULL,
    FOREIGN KEY (flight_id, aircraft_id)
        REFERENCES flights(flight_id, aircraft_id),
    FOREIGN KEY (seat_id, aircraft_id)
        REFERENCES seats(seat_id, aircraft_id)
);

-- Бір рейстегі бір орынға екі белсенді билет сатылмайды
CREATE UNIQUE INDEX uq_active_flight_seat
ON tickets(flight_id, seat_id)
WHERE status NOT IN ('Cancelled', 'Refunded');

-- 12. Багаж
CREATE TABLE baggage (
    baggage_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL
        REFERENCES tickets(ticket_id),
    baggage_tag VARCHAR(30) UNIQUE NOT NULL,
    weight_kg NUMERIC(6,2) NOT NULL
        CHECK (weight_kg > 0),
    baggage_type VARCHAR(30)
        CHECK (baggage_type IN ('Checked', 'Hand', 'Oversized')),
    extra_fee NUMERIC(12,2) DEFAULT 0
        CHECK (extra_fee >= 0),
    status VARCHAR(30) DEFAULT 'Registered',
    registered_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- 13. Төлемдер
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    ticket_id INTEGER NOT NULL
        REFERENCES tickets(ticket_id),
    amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(30) NOT NULL
        CHECK (payment_method IN (
            'Cash', 'Card', 'Kaspi', 'Bank Transfer'
        )),
    payment_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    currency CHAR(3) DEFAULT 'KZT',
    status VARCHAR(20) DEFAULT 'Pending'
        CHECK (status IN (
            'Pending', 'Completed', 'Failed', 'Refunded'
        )),
    transaction_reference VARCHAR(50) UNIQUE NOT NULL
);

-- 14. Рейс статустарының тарихы
CREATE TABLE flight_status_history (
    history_id SERIAL PRIMARY KEY,
    flight_id INTEGER NOT NULL
        REFERENCES flights(flight_id),
    old_status VARCHAR(30),
    new_status VARCHAR(30) NOT NULL,
    changed_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    reason TEXT,
    changed_by VARCHAR(100)
);

-- 15. Билет қайтарымдары
CREATE TABLE refunds (
    refund_id SERIAL PRIMARY KEY,
    payment_id INTEGER NOT NULL
        REFERENCES payments(payment_id),
    refund_amount NUMERIC(12,2) NOT NULL
        CHECK (refund_amount > 0),
    refund_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    reason TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending'
        CHECK (status IN (
            'Pending', 'Approved', 'Completed', 'Rejected'
        )),
    refund_method VARCHAR(30)
);

COMMIT;

-- Құрылған кестелерді тексеру
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Кестелердің жалпы саны
SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE';
