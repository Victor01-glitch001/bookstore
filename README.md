# Bookstore Database Project

Welcome to the Bookstore Database repository — a compact, production-style SQL project that models how customers interact with books in a typical retail environment.

This repo includes:

* Entity Relationship Diagram (ERD) of the full database
* SQL script for creating tables
* SQL inserts for sample data population

---

## Project Overview

This project demonstrates how to design and implement a relational database for a bookstore system. The database tracks customers, books, and their purchase activities using a clean, normalized structure.

At the heart of the model is a many-to-many relationship between Customers and Books, resolved through the Purchases table.

---

## Database Structure (ERD Summary)

### 1. Customers

Stores customer profile information.
Purpose: Identify who is buying books.

### 2. Books

Holds the catalog of books available for sale.
Purpose: Store book details such as titles, authors, genres, and prices.

### 3. Purchases (Bridge Table)

Maps customers to the books they buy.
Includes fields like quantity and purchase date.
*Purpose:* Capture transactional activity between customers and books.

The ERD in the repository visually illustrates these relationships:

* *1 : M* between Customers → Purchases
* *1 : M* between Books → Purchases
* *M : N* between Customers ↔ Books (resolved through Purchases)

---

## What’s Inside the SQL File?

The SQL script includes:

###  *Table Creation*

* CREATE TABLE statements for

  * customers
  * books
  * purchases

###  *Constraints*

* Primary keys
* Foreign keys
* Relationship enforcement matching the ERD

###  *Data Inserts*

* Sample rows for all tables
* Realistic values so you can query immediately

---

##  How to Use
1. Use draw.io to create the ERD model
1. Clone the repository
2. Run the SQL file in your preferred database engine (MySQL / PostgreSQL / SQL Server — adjustable as needed)


---

##  Why This Project Matters

This mini-database is perfect for:

* Practicing SQL querying
* Understanding many-to-many relationships
* Demonstrating database design in your data portfolio
* Teaching foundational data modeling concepts
