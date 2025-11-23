DROP DATABASE IF EXISTS car_dealership;
CREATE DATABASE car_dealership;

CREATE TABLE dealership(
	dealership_id INT AUTO_INCREMENT PRIMARY KEY,
	Name VARCHAR(50) NOT NULL,
	address VARCHAR(50),
    phone VARCHAR(12)
);

CREATE TABLE vehicles(
    VIN VARCHAR(17) PRIMARY KEY,
    make VARCHAR(30),
    model VARCHAR(30),
    year INT,
    color VARCHAR(20),
    mileage INT,
    price DECIMAL(10,2),
    type VARCHAR(20),
    SOLD TINYINT(1) DEFAULT 0
);

CREATE TABLE inventory(
    dealership_id INT,
    VIN VARCHAR(17),
    PRIMARY KEY (dealership_id, VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealership(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE sales_contract(
    id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17),
    customer_name VARCHAR(50),
    sale_price DECIMAL(10,2),
    date_sold DATE,
    dealership_id INT,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealership(dealership_id)
);

INSERT INTO dealership (name, address, phone) VALUES
('Blue Auto Mall', '123 Main St', '555-111-2222'),
('City Motors', '500 Oak Ave', '555-222-3333'),
('Westside Cars', '88 Sunset Blvd', '555-333-4444');

INSERT INTO vehicles (VIN, make, model, year, color, mileage, price, type, SOLD) VALUES
('1HGCM82633A000001', 'Honda', 'Civic', 2020, 'Red', 20000, 18500.00, 'Sedan', 0),
('1HGCM82633A000002', 'Ford', 'Mustang', 2019, 'Red', 15000, 28500.00, 'Coupe', 0),
('1HGCM82633A000003', 'Toyota', 'Camry', 2021, 'White', 10000, 24500.00, 'Sedan', 1),
('1HGCM82633A000004', 'Chevy', 'Silverado', 2018, 'Black', 45000, 32000.00, 'Truck', 0),
('1HGCM82633A000005', 'BMW', 'X5', 2022, 'Blue', 5000, 62000.00, 'SUV', 1);

INSERT INTO inventory VALUES
(1, '1HGCM82633A000001'),
(1, '1HGCM82633A000002'),
(2, '1HGCM82633A000003'),
(3, '1HGCM82633A000004'),
(3, '1HGCM82633A000005');

INSERT INTO sales_contract (VIN, customer_name, sale_price, date_sold, dealership_id) VALUES
('1HGCM82633A000003', 'Sara Harper', 24000.00, '2023-03-19', 2),
('1HGCM82633A000005', 'Adam Jones', 61000.00, '2023-08-27', 3);