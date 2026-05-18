CREATE TABLE Customers (
    customer_id  INTEGER PRIMARY KEY,
    name         TEXT,
    email        TEXT,
    city         TEXT,
    country      TEXT
);

INSERT INTO Customers VALUES
(1, 'Aurora Chen',      'aurora@email.com',   'Shanghai',     'China'),
(2, 'Adora Okafor',     'adora@email.com',    'Lagos',        'Nigeria'),
(3, 'Arbor Patel',      'arbor@email.com',    'Mumbai',       'India'),
(4, 'Amora Gonzalez',   'amora@email.com',    'Mexico City',  'Mexico'),
(5, 'Aldora Kim',       'aldora@email.com',   'Seoul',        'South Korea'),
(6, 'Andora Nwosu',     'andora@email.com',   'Accra',        'Ghana'),
(7, 'Alice Brown',      'alice@email.com',    'London',       'UK'),        -- no "or" → excluded
(8, 'Andrew Clark',     'andrew@email.com',   'Toronto',      'Canada'),   -- no "or" → excluded
(9, 'Boris Tanaka',     'boris@email.com',    'Tokyo',        'Japan');    -- no "A" start → excluded


CREATE TABLE Products (
    product_id    INTEGER PRIMARY KEY,
    product_name  TEXT,
    category      TEXT,
    unit_price    REAL
);

INSERT INTO Products VALUES
(101, 'Solar Panel Kit',   'Energy',       800.00),
(102, 'Water Purifier',    'Healthcare',   150.00),
(103, 'Smart Watch',       'Electronics',  220.00),
(104, 'Rice Cooker',       'Appliances',    60.00),
(105, 'Electric Scooter',  'Transport',    500.00),
(106, 'Air Purifier',      'Healthcare',   180.00);


CREATE TABLE Orders (
    order_id     INTEGER PRIMARY KEY,
    customer_id  INTEGER,
    product_id   INTEGER,
    quantity     INTEGER,
    order_date   TEXT
);

INSERT INTO Orders VALUES
(1001, 1, 101, 3, '2024-01-10'),   -- Aurora     → Solar Panel Kit
(1002, 1, 103, 2, '2024-02-14'),   -- Aurora     → Smart Watch
(1003, 2, 102, 5, '2024-01-22'),   -- Adora      → Water Purifier
(1004, 2, 106, 2, '2024-03-08'),   -- Adora      → Air Purifier
(1005, 3, 105, 4, '2024-02-19'),   -- Arbor      → Electric Scooter
(1006, 3, 104, 6, '2024-04-02'),   -- Arbor      → Rice Cooker
(1007, 4, 101, 2, '2024-03-15'),   -- Amora      → Solar Panel Kit
(1008, 4, 102, 3, '2024-04-20'),   -- Amora      → Water Purifier
(1009, 5, 103, 4, '2024-05-01'),   -- Aldora     → Smart Watch
(1010, 5, 105, 1, '2024-05-10'),   -- Aldora     → Electric Scooter
(1011, 6, 106, 3, '2024-04-25'),   -- Andora     → Air Purifier
(1012, 6, 104, 5, '2024-05-18');   -- Andora     → Rice Cooker


CREATE TABLE ExportCountries (
    export_id   INTEGER PRIMARY KEY,
    order_id    INTEGER,
    country     TEXT,
    export_date TEXT
);

INSERT INTO ExportCountries VALUES
(2001, 1001, 'Germany',      '2024-01-18'),
(2002, 1002, 'USA',          '2024-02-20'),
(2003, 1003, 'France',       '2024-01-28'),
(2004, 1004, 'Brazil',       '2024-03-14'),
(2005, 1005, 'Australia',    '2024-02-26'),
(2006, 1006, 'UAE',          '2024-04-09'),
(2007, 1007, 'Netherlands',  '2024-03-22'),
(2008, 1008, 'Canada',       '2024-04-27'),
(2009, 1009, 'Singapore',    '2024-05-08'),
(2010, 1010, 'New Zealand',  '2024-05-16'),
(2011, 1011, 'Italy',        '2024-05-01'),
(2012, 1012, 'Spain',        '2024-05-24');

-- Q1: Customers whose name starts with 'A' AND contains 'or'
SELECT name, email, city, country
FROM Customers
WHERE name LIKE 'A%or%';


-- Q2: Products ordered by those customers
SELECT c.name, p.product_name, p.category, p.unit_price, o.quantity
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.name LIKE 'A%or%';


-- Q3: Export countries for those customers' orders
SELECT c.name, p.product_name, e.country AS exported_to, e.export_date
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
JOIN ExportCountries e ON o.order_id = e.order_id
WHERE c.name LIKE 'A%or%';