CREATE TABLE vehicle (
    maker VARCHAR(50),
    model VARCHAR(50) PRIMARY KEY,
    type VARCHAR(10)
);

CREATE TABLE car (
    code INT PRIMARY KEY,
    model VARCHAR(50),
    engine_power INT,
    fuel_type VARCHAR(20),
    seats INT,
    price DECIMAL(10, 2),
    FOREIGN KEY (model) REFERENCES vehicle (model)
);

CREATE TABLE truck (
    code INT PRIMARY KEY,
    model VARCHAR(50),
    engine_power INT,
    load_capacity DECIMAL(10, 2),
    fuel_type VARCHAR(20),
    price DECIMAL(10, 2),
    FOREIGN KEY (model) REFERENCES vehicle (model)
);

CREATE TABLE motorcycle (
    code INT PRIMARY KEY,
    model VARCHAR(50),
    engine_power INT,
    fuel_type VARCHAR(20),
    weight DECIMAL(10, 2),
    price DECIMAL(10, 2),
    FOREIGN KEY (model) REFERENCES vehicle (model)
);
