CREATE DATABASE IF NOT EXISTS pm07_v11;
USE pm07_v11;

CREATE TABLE dishes (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    event_at DATE,
    amount DECIMAL(10,2),
    link_id INT,
    quantity INT,
    expires_on DATE
);

CREATE TABLE staff (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    event_at DATE,
    amount DECIMAL(10,2),
    link_id INT,
    quantity INT,
    expires_on DATE
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    event_at DATE,
    amount DECIMAL(10,2),
    link_id INT,
    quantity INT,
    expires_on DATE
);

CREATE TABLE orders_archive LIKE orders;

CREATE TABLE access_probe (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    event_at DATE,
    amount DECIMAL(10,2),
    link_id INT,
    quantity INT,
    expires_on DATE
);

INSERT INTO dishes (id, name, event_at, amount, link_id, quantity, expires_on) VALUES
(1, 'Блюдо 1', '2026-11-01', 10.00, 1, 1, '2026-12-01'),
(2, 'Блюдо 2', '2026-11-02', 20.00, 2, 1, '2026-12-02'),
(3, 'Блюдо 3', '2026-11-03', 30.00, 3, 1, '2026-12-03'),
(4, 'Блюдо 4', '2026-11-04', 40.00, 4, 1, '2026-12-04');

INSERT INTO staff (id, name, event_at, amount, link_id, quantity, expires_on) VALUES
(1, 'Сотрудник 1', '2026-11-01', 10.00, 1, 1, '2026-12-01'),
(2, 'Сотрудник 2', '2026-11-02', 20.00, 2, 1, '2026-12-02'),
(3, 'Сотрудник 3', '2026-11-03', 30.00, 3, 1, '2026-12-03'),
(4, 'Сотрудник 4', '2026-11-04', 40.00, 4, 1, '2026-12-04');

INSERT INTO orders (id, name, event_at, amount, link_id, quantity, expires_on) VALUES
(1, 'Заказ 1', '2026-11-01', 10.00, 1, 1, '2026-12-01'),
(2, 'Заказ 2', '2026-11-02', 20.00, 2, 1, '2026-12-02'),
(3, 'Заказ 3 (старый)', '2026-01-01', 30.00, 3, 1, '2026-02-01'),
(4, 'Заказ 4', '2026-11-04', 40.00, 4, 1, '2026-12-04');

INSERT INTO access_probe (id, name, event_at, amount, link_id, quantity, expires_on) VALUES
(1, 'Проверка', '2026-11-04', 100.00, 1, 1, '2026-12-04');
