CREATE TYPE role AS ENUM ('customer', 'employee', 'manager', 'admin', 'supplier');
CREATE TYPE change_type_enum AS ENUM ('INCREASE', 'DECREASE');
CREATE TYPE announcement_type AS ENUM('STOCK','GENERAL','OVERSTOCK');

CREATE TABLE IF NOT EXISTS "user"(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    name VARCHAR(255) NOT NULL,
    password TEXT NOT NULL,
    role role NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS supplier(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    user_id INTEGER NOT NULL UNIQUE REFERENCES "user"(id) ON DELETE CASCADE,
    company VARCHAR(255) NOT NULL
    -- phone_no VARCHAR(20) NOT NULL,
    -- location VARCHAR(255) NOT NULL
    -- when uncommenting add comma after row
)

CREATE TABLE IF NOT EXISTS employee(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    user_id INTEGER NOT NULL UNIQUE REFERENCES "user"(id) ON DELETE CASCADE
    -- phone_no VARCHAR(20) NOT NULL,
    -- location VARCHAR(255) NOT NULL
    -- when uncommenting add comma after row
);

CREATE TABLE IF NOT EXISTS manager(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    user_id INTEGER NOT NULL UNIQUE REFERENCES "user"(id) ON DELETE CASCADE
    -- phone_no VARCHAR(20) NOT NULL,
    -- location VARCHAR(255) NOT NULL
    -- when uncommenting add comma after row
);

CREATE TABLE IF NOT EXISTS product (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    brand VARCHAR(32),
    name VARCHAR(128) NOT NULL,
    description VARCHAR(512),
    category VARCHAR(64),
    mrp NUMERIC(10,2) NOT NULL,
    selling_price NUMERIC(10,2) NOT NULL
);
CREATE TABLE IF NOT EXISTS branch (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    name VARCHAR(128) NOT NULL
    -- phone_no VARCHAR(20) NOT NULL,
    -- location VARCHAR(255) NOT NULL
    -- when uncommenting add comma after row
);

CREATE TABLE IF NOT EXISTS stock (
    product_id INTEGER,
    branch_id INTEGER,
    quantity_of_item INTEGER,
    PRIMARY KEY (product_id, branch_id),
    FOREIGN KEY (branch_id) REFERENCES branch(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "order" (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    branch_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (branch_id) REFERENCES branch(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES employee(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity_of_item INTEGER NOT NULL CHECK (quantity_of_item > 0),
    selling_price NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES "order"(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(product_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS entry(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    supplier_id INTEGER NOT NULL,
    branch_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (supplier_id) REFERENCES supplier(id) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES branch(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES employee(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS entry_items(
    entry_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity_of_item INTEGER NOT NULL CHECK(quantity_of_item>0),
    cost_of_item NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (entry_id, product_id),
    FOREIGN KEY (entry_id) REFERENCES entry(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS stock_log (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    product_id INTEGER NOT NULL,
    branch_id INTEGER NOT NULL,
    quantity_change INTEGER NOT NULL CHECK(quantity_change>0),
    change_type change('INCREASE', 'DECREASE'),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FORIEGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE,
    FORIEGN KEY (branch_id) REFERENCES branch(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS announcements(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    branch_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    announcement_type ENUM('STOCK', 'GENERAL','OVERSTOCK') NOT NULL DEFAULT 'GENERAL',
    announcement_text VARCHAR(512) NOT NULL,
    announcement_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (branch_id) REFERENCES branch(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE
);
