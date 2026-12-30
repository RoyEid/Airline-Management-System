<a id="readme-top"></a>

<p align="center">
  <img src="docs/banner.svg" width="100%" alt="A departure board made of split flaps shows: Airline Management System. Below it, a sample booking from Beirut to Paris.">
</p>

<h1 align="center">Airline Management System</h1>

<p align="center">
  <b>A Java desktop program that runs the daily work of a small airline: fleet, flights, prices, passengers and bookings with a PDF receipt.</b>
</p>

<p align="center">
  <img alt="Java 21" src="https://img.shields.io/badge/Java-21-FFC61A?style=flat-square&logo=openjdk&logoColor=white&labelColor=17181B">
  <img alt="Swing desktop interface" src="https://img.shields.io/badge/Interface-Swing-FFC61A?style=flat-square&labelColor=17181B">
  <img alt="MySQL" src="https://img.shields.io/badge/MySQL-8_tables-FFC61A?style=flat-square&logo=mysql&logoColor=white&labelColor=17181B">
  <img alt="Apache NetBeans" src="https://img.shields.io/badge/NetBeans-Ant-FFC61A?style=flat-square&logo=apachenetbeanside&logoColor=white&labelColor=17181B">
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/License-MIT-FFC61A?style=flat-square&labelColor=17181B"></a>
</p>

<p align="center">
  <a href="#overview">Overview</a> &nbsp;•&nbsp;
  <a href="#screenshots">Screenshots</a> &nbsp;•&nbsp;
  <a href="#how-it-works">How it works</a> &nbsp;•&nbsp;
  <a href="#data-model">Data model</a> &nbsp;•&nbsp;
  <a href="#getting-started">Getting started</a> &nbsp;•&nbsp;
  <a href="#limitations-and-next-steps">Limitations</a>
</p>

| At a glance | |
|:--|:--|
| **What it does** | An administrator manages the airline data. A reservation agent finds a flight, books it and gives the passenger a receipt. |
| **Problem it solves** | One place for data that is often spread over paper lists and spreadsheets. |
| **Built with** | Java 21, Swing, MySQL through JDBC, iText for PDF, JCalendar |
| **Skills shown** | Object-oriented Java, desktop interfaces, relational database, prepared statements, PDF output |
| **Size** | 12 windows, 8 database tables, about 7000 lines of Java |
| **Run it** | [Import the database and start the JAR](#getting-started) |

---

## Overview

**The problem.** A flight booking needs data from many places: the aircraft and its seats, the airports, the timetable, the
price and the passenger. When these lists are separate, every booking means searching and copying.

**The solution.** One desktop program with two kinds of users. The **administrator** keeps the data of the airline. The
**reservation agent** only sees what a booking needs.

### Features

| Administrator | Reservation agent |
|:--|:--|
| Sees the number of passengers, bookings, aircraft, employees, flights and airports | Adds a passenger |
| Adds and deletes employees, aircraft, airports, flights and prices | Finds the flights between two airports, and their prices |
| Opens each table in the same window | Books a flight in first, business or economy class |
| Adds passengers and bookings | Takes cash or card and makes a PDF receipt |

## Screenshots

Real windows with sample data.

**Administrator panel**

<img src="docs/screens/admin-panel.png" width="100%" alt="Administrator panel with counters and buttons for each table, and the list of eight flights">

**A booking, and the receipt that the program writes**

<table>
  <tr>
    <td width="62%"><img src="docs/screens/booking.png" alt="Booking form: Beirut to Paris on 14 March 2027, flight DM101, economy, cash"></td>
    <td width="38%"><img src="docs/screens/receipt.png" alt="PDF receipt with the payment, the passenger and the flight"></td>
  </tr>
</table>

<details>
<summary><b>More windows: start screen and flight search</b></summary>
<br>

<img src="docs/screens/start.png" width="100%" alt="Start screen with an aircraft and a progress bar">

<img src="docs/screens/search.png" width="100%" alt="Search window with three flights from Beirut to Paris">

</details>

## Tech stack

| Part | Technology | Used for |
|:--|:--|:--|
| Language | Java 21 | Everything |
| Interface | Swing, NetBeans form editor, Nimbus look | 12 windows |
| Database | MySQL, Connector/J 9.0 | 8 tables, prepared statements |
| PDF | iText 5.5 | Payment receipt |
| Date fields | JCalendar 1.4 | Calendar in the forms |
| Build | Apache Ant from NetBeans | JAR file |

## How it works

### From start to window

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#FFC61A","primaryTextColor":"#17181B","primaryBorderColor":"#17181B","lineColor":"#6E7781","textColor":"#17181B","clusterBkg":"#FFF6D9","clusterBorder":"#B98B00","titleColor":"#17181B","edgeLabelBackground":"#FFF6D9","tertiaryColor":"#FFF6D9","tertiaryTextColor":"#17181B","actorBkg":"#FFC61A","actorBorder":"#17181B","actorTextColor":"#17181B","actorLineColor":"#6E7781","signalColor":"#6E7781","signalTextColor":"#6E7781","noteBkgColor":"#FFF6D9","noteTextColor":"#17181B","noteBorderColor":"#B98B00","attributeBackgroundColorOdd":"#FFFFFF","attributeBackgroundColorEven":"#FFF6D9","transitionColor":"#6E7781","transitionLabelColor":"#17181B","stateLabelColor":"#17181B","labelBoxBkgColor":"#FFF6D9","labelBoxBorderColor":"#B98B00","labelTextColor":"#17181B","loopTextColor":"#6E7781","activationBkgColor":"#FFF6D9","activationBorderColor":"#B98B00","secondaryColor":"#FFF6D9","secondaryBorderColor":"#B98B00","tertiaryBorderColor":"#B98B00","rowOdd":"#FFFFFF","rowEven":"#FFF6D9","useGradient":false,"gradientStart":"#17181B","gradientStop":"#17181B"}}}%%
flowchart LR
  L["Loading"] --> I{"Login"}
  I -- "Administrator" --> A["Admin panel"]
  I -- "Customer Service Agent" --> R["Reservation agent"]
  A --> E["Employees"]
  A --> C["Aircraft"]
  A --> P["Airports"]
  A --> F["Flights and prices"]
  A --> B
  R --> PA["New passenger"]
  R --> S["Search flights"]
  R --> B["Book a flight"]
  S --> B
```

### A booking, step by step

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#FFC61A","primaryTextColor":"#17181B","primaryBorderColor":"#17181B","lineColor":"#6E7781","textColor":"#17181B","clusterBkg":"#FFF6D9","clusterBorder":"#B98B00","titleColor":"#17181B","edgeLabelBackground":"#FFF6D9","tertiaryColor":"#FFF6D9","tertiaryTextColor":"#17181B","actorBkg":"#FFC61A","actorBorder":"#17181B","actorTextColor":"#17181B","actorLineColor":"#6E7781","signalColor":"#6E7781","signalTextColor":"#6E7781","noteBkgColor":"#FFF6D9","noteTextColor":"#17181B","noteBorderColor":"#B98B00","attributeBackgroundColorOdd":"#FFFFFF","attributeBackgroundColorEven":"#FFF6D9","transitionColor":"#6E7781","transitionLabelColor":"#17181B","stateLabelColor":"#17181B","labelBoxBkgColor":"#FFF6D9","labelBoxBorderColor":"#B98B00","labelTextColor":"#17181B","loopTextColor":"#6E7781","activationBkgColor":"#FFF6D9","activationBorderColor":"#B98B00","secondaryColor":"#FFF6D9","secondaryBorderColor":"#B98B00","tertiaryBorderColor":"#B98B00","rowOdd":"#FFFFFF","rowEven":"#FFF6D9","useGradient":false,"gradientStart":"#17181B","gradientStop":"#17181B"}}}%%
sequenceDiagram
  participant A as Agent
  participant W as Booking window
  participant C as Controller
  participant D as MySQL
  A->>W: route, date, passenger, class, baggage
  W->>C: flights and times for this route and date
  C->>D: SELECT
  D-->>W: flight numbers, departure and arrival
  A->>W: Book Flight
  W->>W: different airports? date in the future? weight is a number?
  W->>C: does the flight leave at this time? price of this class? a free seat?
  C->>D: SELECT
  W->>C: saveTogether: addReservation, updateFlightReservationsCount, addPayment
  C->>D: one transaction: INSERT the reservation, UPDATE the flight, INSERT the payment
  W-->>A: Payment_313093.pdf
```

The three steps of a booking are one transaction. If the payment cannot be saved, the reservation is taken back too, and no
receipt is written. A full flight cannot be booked.

The windows (`view`) contain no SQL. They call one class, `controller.Controller`, for all database work. The classes in
`Model` describe the data, but the windows pass single values and do not use them yet.

### Passwords and cards

- Passwords are stored as PBKDF2 hashes with a random salt.
- For a card payment, the program saves and prints only the last four digits. The CVV is never saved.

## Data model

```mermaid
%%{init: {"theme":"base","themeVariables":{"primaryColor":"#FFC61A","primaryTextColor":"#17181B","primaryBorderColor":"#17181B","lineColor":"#6E7781","textColor":"#17181B","clusterBkg":"#FFF6D9","clusterBorder":"#B98B00","titleColor":"#17181B","edgeLabelBackground":"#FFF6D9","tertiaryColor":"#FFF6D9","tertiaryTextColor":"#17181B","actorBkg":"#FFC61A","actorBorder":"#17181B","actorTextColor":"#17181B","actorLineColor":"#6E7781","signalColor":"#6E7781","signalTextColor":"#6E7781","noteBkgColor":"#FFF6D9","noteTextColor":"#17181B","noteBorderColor":"#B98B00","attributeBackgroundColorOdd":"#FFFFFF","attributeBackgroundColorEven":"#FFF6D9","transitionColor":"#6E7781","transitionLabelColor":"#17181B","stateLabelColor":"#17181B","labelBoxBkgColor":"#FFF6D9","labelBoxBorderColor":"#B98B00","labelTextColor":"#17181B","loopTextColor":"#6E7781","activationBkgColor":"#FFF6D9","activationBorderColor":"#B98B00","secondaryColor":"#FFF6D9","secondaryBorderColor":"#B98B00","tertiaryBorderColor":"#B98B00","rowOdd":"#FFFFFF","rowEven":"#FFF6D9","useGradient":false,"gradientStart":"#17181B","gradientStop":"#17181B"}}}%%
erDiagram
  airports ||..o{ flight : "origin, destination"
  aircrafts ||..o{ flight : "model"
  flight ||..o{ price_list : "flightNumber"
  flight ||..o{ reservations : "flightNumber"
  passenger ||..o{ reservations : "name"
  reservations ||--o{ payment : "reservationID"
  employee {
    int employeeId PK
    string jobTitle "decides which window opens"
    string username
  }
  aircrafts {
    int AircraftID PK
    string Registration
    int SeatCapacity
    string OwnershipType "owned or leased"
  }
  airports {
    string Code PK
    string Name
  }
  flight {
    int flightId PK
    string flightNumber
    date flightDate
    int availableSeats
    int Reservations
  }
  price_list {
    int price_id PK
    string class_type
    decimal Total
  }
  passenger {
    int passengerId PK
    string passportNumber
  }
  reservations {
    int ReservationId PK
    string class_type
  }
  payment {
    int paymentId PK
    decimal amount
    string paymentMethod
  }
```

A dotted line means that the program connects the tables by a value, such as the flight number. A solid line is a foreign key.
The full definition is in [`docs/schema.sql`](docs/schema.sql).

## Project structure

```text
Airline-Management-System/
├── src/
│   ├── view/               12 windows, made with the NetBeans form editor
│   ├── controller/
│   │   ├── Controller.java All database work
│   │   ├── Passwords.java  Password hashes
│   │   └── Server.java     Connection to MySQL
│   └── Model/              8 data classes
├── dist/                   Finished JAR and its libraries
├── docs/
│   ├── schema.sql          The eight tables
│   └── screens/            Pictures for this README
├── nbproject/  build.xml   NetBeans project
└── LICENSE
```

## Getting started

**You need:** Java 21 or newer and MySQL (or MariaDB, for example from XAMPP) on port 3306.

**1. Get the project and make the database**

```bash
git clone https://github.com/RoyEid/Airline-Management-System.git
cd Airline-Management-System
mysql -u root -p < docs/schema.sql
```

**2. Add the first administrator.** Choose your own password:

```sql
INSERT INTO airline_management_system.employee VALUES
  (100001, 'Your Name', '1990-01-01', 'Male', 'you@example.com', '+961 00 000 000',
   'Administrator', 'Administration', 'admin', 'choose-your-password', CURDATE(), 'active');
```

The program replaces this password with a hash at the first sign-in.

**3. Start it**

```bash
java -jar dist/Airline_Mangement_System.jar
```

Sign in, choose **Administrator** in the list, and add airports, aircraft, flights and prices first. An employee with the job
title `Customer Service Agent` opens the window of the reservation agent.

**Work on the code:** open the folder in Apache NetBeans and press **Run**.

The program connects to `localhost:3306` with the user `root` and an empty password. For other values, set these environment
variables before the start. The file `Config` is only an example. The program does not read it.

| Variable | Standard value |
|:--|:--|
| `AIRLINE_DB_HOST` | `localhost` |
| `AIRLINE_DB_PORT` | `3306` |
| `AIRLINE_DB_NAME` | `airline_management_system` |
| `AIRLINE_DB_USER` | `root` |
| `AIRLINE_DB_PASSWORD` | empty |

## Limitations and next steps

This is a learning project. These points are open:

- [ ] Refund a payment. The table has a field for it, but no window uses it.
- [ ] Automated tests

## Contributing

Ideas and bug reports are welcome. Open an [issue](https://github.com/RoyEid/Airline-Management-System/issues) first.

## License

Released under the [MIT License](LICENSE). iText, JCalendar and MySQL Connector/J keep their own licenses.

## Author

**Roy Eid**, Computer and Communication Engineering  
[GitHub](https://github.com/RoyEid) &nbsp;•&nbsp; [LinkedIn](https://www.linkedin.com/in/royeid02/) &nbsp;•&nbsp; [roy.eid02@gmail.com](mailto:roy.eid02@gmail.com)

<p align="center">
  <a href="https://github.com/RoyEid"><img src="docs/footer.svg" width="100%" alt="Roy Eid, Computer and Communication Engineering. The wire spells his name as a UART signal."></a>
</p>

<p align="right"><a href="#readme-top">Back to top</a></p>
