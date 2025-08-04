CREATE DATABASE ebacexercicio;


CREATE SCHEMA store;

CREATE TABLE store.stock (
    product_id SERIAL PRIMARY KEY,
    name_product VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    description TEXT,
    quantity INTEGER NOT NULL
);

CREATE TABLE store.costumer (
    costumer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(9) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    adress TEXT NOT NULL,
    status_client VARCHAR(20) NOT NULL CHECK (status_client IN ('active', 'inactive'))
);

CREATE TABLE store.product(
    product_id SERIAL PRIMARY KEY,
    name_product VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    description TEXT,
    stock_id INTEGER NOT NULL
);