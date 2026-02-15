CREATE DATABASE courier_db;
USE courier_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200)
);

CREATE TABLE couriers (
    courier_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id INT,
    receiver_name VARCHAR(100),
    receiver_phone VARCHAR(15),
    receiver_address VARCHAR(200),
    weight DECIMAL(6,2),
    status VARCHAR(30),
    booked_date DATE,
    delivery_date DATE,
    FOREIGN KEY (sender_id) REFERENCES customers(customer_id)
);

CREATE TABLE tracking (
    track_id INT AUTO_INCREMENT PRIMARY KEY,
    courier_id INT,
    location VARCHAR(100),
    status VARCHAR(50),
    update_time DATETIME,
    FOREIGN KEY (courier_id) REFERENCES couriers(courier_id)
);




INSERT INTO customers (name,phone,address) VALUES
('Akash','9876543210','Chennai'),
('Rahul','9876500000','Mumbai'),
('Priya','9876511111','Delhi');

INSERT INTO couriers
(sender_id,receiver_name,receiver_phone,receiver_address,weight,status,booked_date)
VALUES
(1,'Arun','9000000001','Bangalore',2.5,'Booked','2024-06-01'),
(2,'Sneha','9000000002','Hyderabad',1.2,'In Transit','2024-06-02'),
(3,'Kumar','9000000003','Pune',3.0,'Delivered','2024-06-03');

INSERT INTO tracking (courier_id,location,status,update_time) VALUES
(1,'Chennai Hub','Booked',NOW()),
(2,'Mumbai Hub','In Transit',NOW()),
(3,'Pune Center','Delivered',NOW());



SELECT
c.name AS sender,
cr.receiver_name,
cr.status,
t.location,
t.update_time
FROM couriers cr
JOIN customers c ON cr.sender_id = c.customer_id
JOIN tracking t ON cr.courier_id = t.courier_id;

CREATE VIEW courier_report AS
SELECT
cr.courier_id,
c.name AS sender,
cr.receiver_name,
cr.status,
cr.booked_date,
cr.delivery_date
FROM couriers cr
JOIN customers c ON cr.sender_id = c.customer_id;

SELECT * FROM courier_report;
DELIMITER $$

CREATE TRIGGER after_courier_book
AFTER INSERT ON couriers
FOR EACH ROW
BEGIN
    INSERT INTO tracking(courier_id,location,status,update_time)
    VALUES(NEW.courier_id,'Origin Hub','Booked',NOW());
END $$

DELIMITER ;
SELECT status, COUNT(*) AS total FROM couriers GROUP BY status;



