-- Database schema for the Airline Management System.
-- The application connects to MySQL on localhost:3306 and expects a database named
-- `airline_management_system` (see src/controller/Server.java).
-- Tables and columns follow the queries in src/controller/Controller.java.

CREATE DATABASE IF NOT EXISTS airline_management_system
  DEFAULT CHARACTER SET utf8mb4;

USE airline_management_system;

CREATE TABLE employee (
  employeeId    INT          NOT NULL,
  fullName      VARCHAR(100) NOT NULL,
  Date_Of_Birth DATE         NOT NULL,
  Gender        VARCHAR(20)  NOT NULL,
  email         VARCHAR(100) NOT NULL,
  phone         VARCHAR(30)  NOT NULL,
  jobTitle      VARCHAR(60)  NOT NULL,           -- 'Administrator' and 'Customer Service Agent' can log in
  department    VARCHAR(60)  NOT NULL,
  username      VARCHAR(60)  NOT NULL,
  passwordHash  VARCHAR(255) NOT NULL,           -- PBKDF2 hash. A plain value is replaced at the first sign-in.
  hireDate      DATE         NOT NULL,
  active        VARCHAR(20)  NOT NULL DEFAULT 'active',
  PRIMARY KEY (employeeId)
);

CREATE TABLE aircrafts (
  AircraftID       INT           NOT NULL,
  Registration     VARCHAR(30)   NOT NULL,
  Manufacture      VARCHAR(60)   NOT NULL,
  Model            VARCHAR(60)   NOT NULL,
  SeatCapacity     INT           NOT NULL,
  CurrentStatus    VARCHAR(40)   NOT NULL,
  OwnershipType    VARCHAR(20)   NOT NULL,
  LeaseExpiry      DATE          DEFAULT NULL,   -- only for leased aircraft
  PurchasePrice    DECIMAL(15,2) NOT NULL,
  MonthlyLease     DECIMAL(15,2) DEFAULT NULL,   -- only for leased aircraft
  FirstClassSeats  INT           NOT NULL,
  BusinessSeats    INT           NOT NULL,
  EconomySeats     INT           NOT NULL,
  EngineType       VARCHAR(60)   NOT NULL,
  EngineCount      INT           NOT NULL,
  FuelCapacity     INT           NOT NULL,
  PRIMARY KEY (AircraftID)
);

CREATE TABLE airports (
  Code    VARCHAR(10)  NOT NULL,
  Name    VARCHAR(100) NOT NULL,
  Country VARCHAR(60)  NOT NULL,
  City    VARCHAR(60)  NOT NULL,
  PRIMARY KEY (Code)
);

CREATE TABLE flight (
  flightId          INT         NOT NULL AUTO_INCREMENT,
  flightNumber      VARCHAR(20) NOT NULL,
  origin            VARCHAR(10) NOT NULL,        -- airport code
  destination       VARCHAR(10) NOT NULL,        -- airport code
  flightDate        DATE        NOT NULL,
  departureOnlyTime TIME        NOT NULL,
  arrivalOnlyTime   TIME        NOT NULL,
  flightStatus      VARCHAR(20) NOT NULL DEFAULT 'SCHEDULED',
  aircraftModel     VARCHAR(80) NOT NULL,
  availableSeats    INT         NOT NULL,
  Reservations      INT         NOT NULL DEFAULT 0,
  PRIMARY KEY (flightId)
);

CREATE TABLE price_list (
  price_id           INT           NOT NULL AUTO_INCREMENT,
  flightNumber       VARCHAR(20)   NOT NULL,
  class_type         VARCHAR(20)   NOT NULL,     -- First, Business or Economy
  base_price         DECIMAL(10,2) NOT NULL,
  taxes_fees         DECIMAL(10,2) NOT NULL,
  baggage_fee        DECIMAL(10,2) NOT NULL,
  meal_fee           DECIMAL(10,2) NOT NULL,
  seat_selection_fee DECIMAL(10,2) NOT NULL,
  Total              DECIMAL(10,2) NOT NULL,
  currency           VARCHAR(10)   NOT NULL,
  PRIMARY KEY (price_id)
);

CREATE TABLE passenger (
  passengerId    INT          NOT NULL,
  fullName       VARCHAR(100) NOT NULL,
  email          VARCHAR(100) NOT NULL,
  phone          VARCHAR(30)  NOT NULL,
  passportNumber VARCHAR(30)  NOT NULL,
  nationality    VARCHAR(60)  NOT NULL,
  dateOfBirth    DATE         NOT NULL,
  gender         VARCHAR(20)  NOT NULL,
  PRIMARY KEY (passengerId)
);

CREATE TABLE reservations (
  ReservationId    INT           NOT NULL,
  `passenger Name` VARCHAR(100)  NOT NULL,
  class_type       VARCHAR(20)   NOT NULL,
  `From`           VARCHAR(10)   NOT NULL,
  `To`             VARCHAR(10)   NOT NULL,
  flightNumber     VARCHAR(20)   NOT NULL,
  flightDate       DATE          NOT NULL,
  `Departure Time` TIME          NOT NULL,
  `Arrival Time`   TIME          NOT NULL,
  `Bagagge Weight` DECIMAL(6,2)  NOT NULL,       -- column name as used in the code
  PRIMARY KEY (ReservationId)
);

CREATE TABLE payment (
  paymentId         INT           NOT NULL,
  reservationID     INT           NOT NULL,
  ReservationType   VARCHAR(20)   NOT NULL,
  paymentDate       DATE          NOT NULL,
  amount            DECIMAL(10,2) NOT NULL,
  paymentMethod     VARCHAR(20)   NOT NULL,      -- CASH or CARD
  `Card Number`     INT           DEFAULT NULL,  -- only the last four digits
  cvv               INT           DEFAULT NULL,  -- not used, always 0
  ExpiryDate        DATE          DEFAULT NULL,
  `Billing Address` VARCHAR(255)  DEFAULT NULL,
  isRefunded        BOOLEAN       NOT NULL DEFAULT FALSE,
  PRIMARY KEY (paymentId),
  CONSTRAINT payment_reservation FOREIGN KEY (reservationID) REFERENCES reservations (ReservationId)
);
