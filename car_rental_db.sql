USE car_rental_db;
CREATE TABLE branch (
    branch_id    INT AUTO_INCREMENT PRIMARY KEY,
    branch_name  VARCHAR(80)  NOT NULL UNIQUE,
    city         VARCHAR(60)  NOT NULL,
    phone        VARCHAR(20)  NOT NULL
) ;


CREATE TABLE employee (
    employee_id  INT AUTO_INCREMENT PRIMARY KEY,
    branch_id    INT          NOT NULL,
    full_name    VARCHAR(100) NOT NULL,
    job_role     ENUM('Manager','Rental Agent','Mechanic','Accountant') NOT NULL,
    phone        VARCHAR(20)  NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    hire_date    DATE         NOT NULL,
    CONSTRAINT fk_employee_branch FOREIGN KEY (branch_id)
        REFERENCES branch(branch_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ;


CREATE TABLE customer (
    customer_id    INT AUTO_INCREMENT PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    national_id    VARCHAR(20)  NOT NULL UNIQUE,
    license_no     VARCHAR(20)  NOT NULL UNIQUE,
    phone          VARCHAR(20)  NOT NULL,
    email          VARCHAR(100) UNIQUE,
    address        VARCHAR(150),
    registered_on  DATE         NOT NULL DEFAULT (CURRENT_DATE)
) ;


CREATE TABLE vehicle_category (
    category_id    INT AUTO_INCREMENT PRIMARY KEY,
    category_name  VARCHAR(50)   NOT NULL UNIQUE,
    daily_rate     DECIMAL(10,2) NOT NULL CHECK (daily_rate > 0),
    seats          TINYINT       NOT NULL CHECK (seats BETWEEN 1 AND 60)
) ;


CREATE TABLE vehicle (
    vehicle_id   INT AUTO_INCREMENT PRIMARY KEY,
    category_id  INT          NOT NULL,
    branch_id    INT          NOT NULL,
    plate_no     VARCHAR(15)  NOT NULL UNIQUE,
    make         VARCHAR(40)  NOT NULL,
    model        VARCHAR(40)  NOT NULL,
    model_year   YEAR         NOT NULL,
    color        VARCHAR(30),
    status       ENUM('Available','Rented','Maintenance') NOT NULL DEFAULT 'Available',
    CONSTRAINT fk_vehicle_category FOREIGN KEY (category_id)
        REFERENCES vehicle_category(category_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_vehicle_branch FOREIGN KEY (branch_id)
        REFERENCES branch(branch_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ;


CREATE TABLE rental (
    rental_id             INT AUTO_INCREMENT PRIMARY KEY,
    customer_id           INT           NOT NULL,
    vehicle_id            INT           NOT NULL,
    employee_id           INT           NOT NULL,
    pickup_date           DATE          NOT NULL,
    expected_return_date  DATE          NOT NULL,
    actual_return_date    DATE          NULL,
    daily_rate            DECIMAL(10,2) NOT NULL CHECK (daily_rate > 0),
    total_amount          DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0),
    rental_status         ENUM('Booked','Active','Completed','Cancelled') NOT NULL DEFAULT 'Booked',
    CONSTRAINT chk_rental_dates CHECK (expected_return_date >= pickup_date),
    CONSTRAINT fk_rental_customer FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_rental_vehicle FOREIGN KEY (vehicle_id)
        REFERENCES vehicle(vehicle_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_rental_employee FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ;


CREATE TABLE payment (
    payment_id      INT AUTO_INCREMENT PRIMARY KEY,
    rental_id       INT           NOT NULL,
    amount          DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    payment_method  ENUM('Cash','M-Pesa','Card','Bank Transfer') NOT NULL,
    payment_date    DATE          NOT NULL,
    reference_no    VARCHAR(30)   UNIQUE,
    CONSTRAINT fk_payment_rental FOREIGN KEY (rental_id)
        REFERENCES rental(rental_id) ON UPDATE CASCADE ON DELETE CASCADE
) ;



INSERT INTO branch (branch_name, city, phone) VALUES
('Nairobi CBD',      'Nairobi',  '0700000001'),
('Westlands',        'Nairobi',  '0700000002'),
('Mombasa Nyali',    'Mombasa',  '0700000003'),
('Kisumu Central',   'Kisumu',   '0700000004'),
('Nakuru Town',      'Nakuru',   '0700000005'),
('Eldoret Town',     'Eldoret',  '0700000006'),
('Kericho Town',     'Kericho',  '0700000007'),
('Thika Road',       'Nairobi',  '0700000008'),
('JKIA Airport',     'Nairobi',  '0700000009'),
('Malindi',          'Malindi',  '0700000010');

INSERT INTO employee (branch_id, full_name, job_role, phone, email, hire_date) VALUES
(1,  'Alice Wanjiru',   'Manager',      '0711000001', 'alice@carrental.test',   '2020-01-15'),
(1,  'Brian Otieno',    'Rental Agent', '0711000002', 'brian@carrental.test',   '2021-03-10'),
(2,  'Carol Chebet',    'Rental Agent', '0711000003', 'carol@carrental.test',   '2021-06-01'),
(3,  'David Mwangi',    'Manager',      '0711000004', 'david@carrental.test',   '2019-09-20'),
(4,  'Esther Akinyi',   'Rental Agent', '0711000005', 'esther@carrental.test',  '2022-02-14'),
(5,  'Felix Kiprono',   'Mechanic',     '0711000006', 'felix@carrental.test',   '2020-11-05'),
(6,  'Grace Njeri',     'Accountant',   '0711000007', 'grace@carrental.test',   '2021-08-23'),
(7,  'Hassan Omar',     'Rental Agent', '0711000008', 'hassan@carrental.test',  '2023-01-09'),
(9,  'Irene Kamau',     'Rental Agent', '0711000009', 'irene@carrental.test',   '2022-07-18'),
(10, 'James Kariuki',   'Manager',      '0711000010', 'james@carrental.test',   '2018-05-30');

INSERT INTO customer (full_name, national_id, license_no, phone, email, address, registered_on) VALUES
('Peter Kimani',    '10000001', 'DL-A001', '0722000001', 'peter@mail.test',   'Nairobi',  '2026-01-05'),
('Mary Atieno',     '10000002', 'DL-A002', '0722000002', 'mary@mail.test',    'Kisumu',   '2026-01-12'),
('John Rotich',     '10000003', 'DL-A003', '0722000003', 'john@mail.test',    'Kericho',  '2026-02-03'),
('Susan Mutua',     '10000004', 'DL-A004', '0722000004', 'susan@mail.test',   'Machakos', '2026-02-17'),
('Daniel Kiplagat', '10000005', 'DL-A005', '0722000005', 'daniel@mail.test',  'Eldoret',  '2026-03-01'),
('Lucy Wambui',     '10000006', 'DL-A006', '0722000006', 'lucy@mail.test',    'Nakuru',   '2026-03-22'),
('Samuel Ochieng',  '10000007', 'DL-A007', '0722000007', 'samuel@mail.test',  'Mombasa',  '2026-04-09'),
('Naomi Jepkoech',  '10000008', 'DL-A008', '0722000008', 'naomi@mail.test',   'Bomet',    '2026-05-14'),
('Kevin Mwenda',    '10000009', 'DL-A009', '0722000009', 'kevin@mail.test',   'Meru',     '2026-06-02'),
('Faith Njoki',     '10000010', 'DL-A010', '0722000010', 'faith@mail.test',   'Thika',    '2026-07-19');

INSERT INTO vehicle_category (category_name, daily_rate, seats) VALUES
('Economy',     3500.00,  4),   -- 1
('Compact',     4000.00,  5),   -- 2
('Sedan',       5000.00,  5),   -- 3
('SUV',         8000.00,  7),   -- 4
('Luxury',     15000.00,  5),   -- 5
('Van',         9000.00,  9),   -- 6
('Pickup',      7000.00,  5),   -- 7
('Hatchback',   3800.00,  5),   -- 8
('Minibus',    12000.00, 14),   -- 9
('Executive',  18000.00,  5);   -- 10

INSERT INTO vehicle (category_id, branch_id, plate_no, make, model, model_year, color, status) VALUES
(1,  1, 'KDA 101A', 'Toyota',        'Vitz',        2019, 'White',  'Available'),
(4,  2, 'KDB 202B', 'Toyota',        'Prado',       2020, 'Black',  'Available'),
(3,  3, 'KDC 303C', 'Toyota',        'Premio',      2018, 'Silver', 'Available'),
(5,  1, 'KDD 404D', 'Mercedes-Benz', 'E-Class',     2021, 'Black',  'Available'),
(6,  4, 'KDE 505E', 'Toyota',        'Hiace',       2019, 'White',  'Available'),
(7,  5, 'KDF 606F', 'Isuzu',         'D-Max',       2020, 'Grey',   'Maintenance'),
(2,  7, 'KDG 707G', 'Mazda',         'Demio',       2019, 'Red',    'Available'),
(8,  8, 'KDH 808H', 'Suzuki',        'Swift',       2022, 'Blue',   'Available'),
(9,  9, 'KDJ 909J', 'Toyota',        'Coaster',     2018, 'White',  'Rented'),
(10, 9, 'KDK 010K', 'BMW',           '7 Series',    2022, 'Black',  'Rented');

INSERT INTO rental (customer_id, vehicle_id, employee_id, pickup_date, expected_return_date, actual_return_date, daily_rate, total_amount, rental_status) VALUES
(1,  1,  2, '2026-10-01', '2026-10-04', '2026-10-04',  3500.00,  10500.00, 'Completed'),
(2,  2,  3, '2026-10-02', '2026-10-06', '2026-10-06',  8000.00,  32000.00, 'Completed'),
(3,  3,  4, '2026-10-05', '2026-10-08', '2026-10-08',  5000.00,  15000.00, 'Completed'),
(4,  4,  1, '2026-10-10', '2026-10-12', '2026-10-12', 15000.00,  30000.00, 'Completed'),
(5,  5,  5, '2026-10-15', '2026-10-20', '2026-10-20',  9000.00,  45000.00, 'Completed'),
(6,  6,  6, '2026-11-01', '2026-11-05', '2026-11-05',  7000.00,  28000.00, 'Completed'),
(7,  7,  8, '2026-11-10', '2026-11-13', '2026-11-13',  4000.00,  12000.00, 'Completed'),
(8,  8,  8, '2026-11-20', '2026-11-24', '2026-11-24',  3800.00,  15200.00, 'Completed'),
(9,  9,  9, '2026-12-01', '2026-12-06', NULL,         12000.00,  60000.00, 'Active'),
(10, 10, 9, '2026-12-03', '2026-12-05', NULL,         18000.00,  36000.00, 'Active');

INSERT INTO payment (rental_id, amount, payment_method, payment_date, reference_no) VALUES
(1,  10500.00, 'M-Pesa',        '2026-10-01', 'MP-0001'),
(2,  32000.00, 'Card',          '2026-10-02', 'CD-0002'),
(3,  15000.00, 'Cash',          '2026-10-05', 'CS-0003'),
(4,  30000.00, 'Bank Transfer', '2026-10-10', 'BT-0004'),
(5,  45000.00, 'M-Pesa',        '2026-10-15', 'MP-0005'),
(6,  28000.00, 'Card',          '2026-11-01', 'CD-0006'),
(7,  12000.00, 'Cash',          '2026-11-10', 'CS-0007'),
(8,  15200.00, 'M-Pesa',        '2026-11-20', 'MP-0008'),
(9,  20000.00, 'M-Pesa',        '2026-12-01', 'MP-0009'),   -- deposit
(10, 15000.00, 'Card',          '2026-12-03', 'CD-0010');   -- deposit

