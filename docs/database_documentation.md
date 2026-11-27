# Database Documentation

## CASE 21 — Airline Management System

Орындаған: Сейдразах Әмина Ибадуллақызы

## 1. Мәліметтер базасы туралы ақпарат

- Database: airline_management
- DBMS: PostgreSQL 17
- Database Tool: pgAdmin 4
- Editor: Visual Studio Code
- Кестелер саны: 15
- Қосымша индекстер саны: 13
- SQL сұраныстарының саны: 50

## 2. Мәліметтер базасының құрылымы

| № | Кесте атауы | Сипаттамасы | Жазбалар саны |
|---|---|---|---|
| 1 | passengers | Жолаушылар | 300 |
| 2 | airports | Әуежайлар | 20 |
| 3 | routes | Ұшу бағыттары | 30 |
| 4 | aircraft_models | Ұшақ модельдері | 10 |
| 5 | aircrafts | Ұшақтар | 30 |
| 6 | flights | Рейстер | 500 |
| 7 | pilots | Ұшқыштар | 50 |
| 8 | crew_members | Экипаж мүшелері | 100 |
| 9 | flight_crew | Рейс экипажы | 2000 |
| 10 | seats | Орындар | 6777 |
| 11 | tickets | Билеттер | 1500 |
| 12 | baggage | Жолаушылар жүгі | 1000 |
| 13 | payments | Төлемдер | 700 |
| 14 | flight_status_history | Рейс статустарының тарихы | 1000 |
| 15 | refunds | Ақша қайтарымдары | 100 |

## 3. Мәліметтер базасының байланыстары

Кестелер PRIMARY KEY және FOREIGN KEY арқылы
өзара байланыстырылған.

Негізгі байланыстар:

- aircraft_models → aircrafts
- airports → routes
- routes → flights
- aircrafts → flights
- passengers → tickets
- flights → tickets
- tickets → baggage
- tickets → payments
- flights → flight_crew
- flights → flight_status_history

## 4. Мәліметтердің тұтастығы

Мәліметтердің дұрыстығын қамтамасыз ету үшін
келесі SQL шектеулері қолданылады:

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK
- DEFAULT

Сұраныстардың орындалу жылдамдығын арттыру
мақсатында 13 қосымша индекс құрылды.

## 5. SQL сұраныстары

Жобада 50 SQL тапсырмасы орындалды.

Қолданылған SQL операторлары мен функциялары:

- SELECT
- WHERE
- ORDER BY
- DISTINCT
- BETWEEN
- LIKE
- IN
- COUNT
- SUM
- AVG
- MIN
- MAX
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- CASE
- UPDATE
- DELETE
- BEGIN
- ROLLBACK

## 6. ERD диаграммасы

Мәліметтер базасының құрылымы мен кестелердің
өзара байланыстары ERD диаграммасында көрсетілген.

![ERD Diagram](erd.png)

## 7. Бизнес көрсеткіштері

- Жолаушылар саны: 300
- Әуежайлар саны: 20
- Бағыттар саны: 30
- Ұшақтар саны: 30
- Рейстер саны: 500
- Билеттер саны: 1500
- Төлемдер саны: 700
- Қайтарымдар саны: 100
- Билеттердің жалпы құны: 187 941 370 KZT
- Билеттің орташа бағасы: 125 294,25 KZT

## 8. Қолданылған технологиялар

- PostgreSQL 17
- pgAdmin 4
- SQL
- Visual Studio Code
- Markdown
- Git
- GitHub

## 9. Қорытынды

Airline Management System мәліметтер базасы
әуе компаниясының қызметін басқаруға арналған.

Жоба жолаушыларды тіркеу, рейстерді басқару,
билеттерді есепке алу, төлемдерді бақылау және
бизнес көрсеткіштерін талдау мүмкіндіктерін қамтиды.