-- ============================================================
--  SQL Setup Script for Hibernate HQL Delivery Project
--  Database : fsadendexam
-- ============================================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS fsadendexam;

-- Step 2: Switch to the database
USE fsadendexam;

-- Step 3: (Optional) Hibernate will auto-create the table with hbm2ddl.auto=update
-- But here is the equivalent DDL for reference:

CREATE TABLE IF NOT EXISTS delivery (
    delivery_id       INT          NOT NULL AUTO_INCREMENT,
    delivery_name     VARCHAR(100) NOT NULL,
    delivery_date     DATE         NOT NULL,
    delivery_status   VARCHAR(50)  NOT NULL,
    sender_name       VARCHAR(100) NOT NULL,
    receiver_name     VARCHAR(100) NOT NULL,
    delivery_address  VARCHAR(255) NOT NULL,
    weight_kg         DOUBLE       DEFAULT 0.0,
    tracking_number   VARCHAR(50)  UNIQUE,
    PRIMARY KEY (delivery_id)
);

-- Step 4: (Optional) Verify the table
DESCRIBE delivery;
