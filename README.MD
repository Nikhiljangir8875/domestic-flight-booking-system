Domestic Flight Booking System
Overview
Domestic Flight Booking System is an airline management and ticket booking application developed using RPGLE, DB2, and DSPF on IBM i (AS400).

The system allows administrators, airlines, and passengers to manage flight scheduling, bookings, and customer information efficiently through a 5250 screen interface.

This project was developed as part of the Programmers.io Fresher Hiring Case Study 2026.

Technologies Used
IBM i (AS400)
RPGLE (ILE RPG)
DB2 Database
DSPF (Display Files)
SQL
PUB400 Server
System Modules
1. Admin Module
Admin manages the overall system.

Functions:

Manage Airlines
Manage Customers
View Bookings
View Flights
Manage Complaints
Control File Setup
2. Airline Module
Airlines can manage their flights and profile.

Functions:

Schedule Flights
View / Manage Flights
Manage Bookings
Update Airline Profile
Change Password
3. Customer Module
Customers can register and book flights.

Functions:

User Registration
Login / Forgot Password
Search Flights
Book Tickets
View Booking History
Submit Complaints
Give Ratings
Database Tables
The system uses DB2 tables such as:

CONTROLTBL
LOGINPF
AIRMASTER
USERMASTER
PSNGRPF
FLIGHTPF
BOOKINGPF
TICKETPF
RATINGPF
GRIEVPF
These tables store information related to users, airlines, flights, bookings, tickets, complaints, and ratings.

Project Structure
Project Structure
Domestic-Flight-Booking-System
│
├── Database
│ └── dbse.sql
│
├── RPGLE
│ ├── adminpgm.rpgle
│ ├── airpgm.rpgle
│ ├── bookpgm.sqlrpgle
│ ├── loginpgm.sqlrpgle
│ ├── paypgm.sqlrpgle
│ ├── srchpgm.sqlrpgle
│ └── userpgm.rpgle
│
├── DSPF
│ ├── bookdspf.dspf
│ ├── logindspf.dspf
│ ├── menudspf.dspf
│ ├── paydspf.dspf
│ └── srchdspf.dspf

Features
User authentication system
Flight search and booking
Airline management
Passenger management
Ticket generation
Complaint management
Rating and feedback system
How to Run the Project
Login to IBM i server (PUB400)
Create required libraries and source physical files
Upload SQL, RPGLE and DSPF source members
Create database tables using SQL
Compile DSPF and RPG programs
Run the login program
7.Run command in 5250 simulator CALL [LIBERARY_NAME/FILE_NAME]
Author
Nikhil Jangir
B.Tech – Computer Science Engineering
India

License
This project is created for educational and assessment purposes.

