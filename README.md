# Drink Store Database Project

This repository contains a simple relational database design for a *Drink Store Management System, including an **Entity-Relationship Diagram (ERD)* and an *SQL script* used to create and populate the database.

---

##  Project Overview

The goal of this project is to model how a drink store manages its customers, employees, departments, products, and sales.
The ERD outlines the core entities and their relationships, while the SQL file includes table creation statements and sample data insertions.

---

##  Entities in the ERD

The ERD contains the following main entities:

### 1. Supervisor

* Represents supervisors responsible for overseeing departments.
* Related to departments through the *heads* relationship.

### 2. Department

* Functional areas within the store.
* Headed by a supervisor.
* Connected to employees assigned to each department.

### 3. Employees

* Store employees who work in various departments.
* Linked to departments via the *post* (assigned/works in) relationship.

### 4. Products

* Items the store sells.
* Connected to customers through the purchase relationship and to employees through the sell relationship (which tracks which employee sold what).

### 5. Customer

* Customers who purchase drinks from the store.
* Connected to products via Purchase.
* Also linked through the pays relationship to represent transactions.

---

##  Relationships Highlighted in the ERD

* Supervisor —heads→ Department
* Department —post→ Employees
* Employees —sell→ Products
* Customer —Purchase→ Products
* Supervisor —pays→ Employees/Store (depending on how the schema defines it)

These relationships help capture the workflow of sales, staff responsibilities, and customer activity.

---

##  Contents of This Repository

### 1. ERD File

* The ERD (draw.io file) visually represents the database structure, entities, and relationships.

### 2. SQL Script

Includes:

* Creation of all tables in the database
* Primary and foreign key constraints
* Insert statements with sample data
* A fully functional schema ready for testing or extension

---

##  How to Use

1. Using the draw.io to create, view and edit the ERD.
2. Run the SQL script in your preferred database environment (MySQL, PostgreSQL, etc.).
