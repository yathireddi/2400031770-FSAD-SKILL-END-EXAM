# Hibernate HQL Delivery Project

## Overview
Maven-based Hibernate project implementing HQL (Hibernate Query Language) on a `Delivery` entity.

**Package:** `com.klef.fsad.exam`  
**Database:** `fsadendexam`

---

## Project Structure

```
HibernateDeliveryProject/
├── pom.xml                                         <- Maven dependencies
├── setup.sql                                       <- MySQL DB setup script
├── README.md
└── src/
    └── main/
        ├── java/
        │   └── com/klef/fsad/exam/
        │       ├── Delivery.java                   <- Entity class
        │       └── ClientDemo.java                 <- HQL operations
        └── resources/
            └── hibernate.cfg.xml                   <- Hibernate configuration
```

---

## Entity: Delivery

| Column            | Java Field        | Type        | Description              |
|-------------------|-------------------|-------------|--------------------------|
| delivery_id       | id                | int         | Primary Key (auto)       |
| delivery_name     | name              | String      | Package / delivery name  |
| delivery_date     | deliveryDate      | LocalDate   | Scheduled delivery date  |
| delivery_status   | status            | String      | Current status           |
| sender_name       | senderName        | String      | Sender's full name       |
| receiver_name     | receiverName      | String      | Receiver's full name     |
| delivery_address  | deliveryAddress   | String      | Delivery address         |
| weight_kg         | weightKg          | double      | Package weight in kg     |
| tracking_number   | trackingNumber    | String      | Unique tracking ID       |

---

## HQL Operations in ClientDemo

### I. Insert Records (Persistent Object)
```java
session.save(delivery);  // transient → persistent
```
Five sample records are inserted using Hibernate's session.save().

### II. Delete by ID (HQL Positional Parameter)
```java
String hql = "DELETE FROM Delivery WHERE id = ?1";
Query<?> query = session.createQuery(hql);
query.setParameter(1, deliveryId);
query.executeUpdate();
```
Uses a positional parameter `?1` to delete a specific record by its ID.

---

## Prerequisites

- Java 11+
- Maven 3.6+
- MySQL 8.0+

---

## Setup & Run

### Step 1 — Create Database
```sql
CREATE DATABASE fsadendexam;
```
Or run the provided `setup.sql`:
```bash
mysql -u root -p < setup.sql
```

### Step 2 — Configure DB Credentials
Edit `src/main/resources/hibernate.cfg.xml`:
```xml
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">YOUR_PASSWORD</property>
```

### Step 3 — Build
```bash
mvn clean compile
```

### Step 4 — Run
```bash
mvn exec:java -Dexec.mainClass="com.klef.fsad.exam.ClientDemo"
```
Or run `ClientDemo.java` directly from your IDE (Eclipse / IntelliJ).

---

## Expected Output

```
=========================================================
  Hibernate HQL Demo — Delivery Entity                  
  Database : fsadendexam                                
=========================================================

=== I. INSERTING DELIVERY RECORDS (Persistent Object) ===
Inserted -> Delivery { ID=1, Name=Express Parcel, ... }
...
[SUCCESS] All 5 records inserted.

--- All Delivery Records After Insert ---
  Total records: 5
  ...

=== II. DELETE RECORD BY ID USING HQL POSITIONAL PARAMETER ===
Attempting to delete Delivery with ID = 2
[SUCCESS] Deleted 1 record(s) with ID = 2

--- All Delivery Records After Delete ---
  Total records: 4
  ...
```
