CREATE TABLE table_categories (
    id INT NOT NULL AUTO_INCREMENT,
    designation VARCHAR(50) NOT NULL UNIQUE,
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

CREATE TABLE table_users (
     id INT AUTO_INCREMENT NOT NULL,
     `name` VARCHAR(50) NOT NULL UNIQUE,
     email VARCHAR(100) NOT NULL UNIQUE,
     password_hash VARCHAR(255) NOT NULL,
     `role` VARCHAR(29) NOT NULL DEFAULT 'waiter',
     enabled BOOLEAN NOT NULL DEFAULT TRUE,
     created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
     PRIMARY KEY (id)
);

CREATE TABLE table_orders (
     id INT AUTO_INCREMENT NOT NULL,
     id_poduct INT NOT NULL,
     id_bill INT NOT NULL,
     quantity INT NOT NULL DEFAULT 1,
     unit_price DECIMAL(10,2) NOT NULL,
     `status` VARCHAR(20) NOT NULL DEFAULT 'pending',
     observation VARCHAR(255),
     created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
     PRIMARY KEY (id)
);

CREATE TABLE table_bills (
     id INT AUTO_INCREMENT NOT NULL,
     id_reservation INT NOT NULL,table_spots
     id_spot INT NOT NULL,
     id_user INT,
     total_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
     `status` VARCHAR(20) NOT NULL DEFAULT 'open',
     paid_at DATETIME,
     created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
     PRIMARY KEY(id)
);

CREATE TABLE table_reservation (
     id INT AUTO_INCREMENT NOT NULL,
     id_spot INT NOT NULL,
     `name` VARCHAR(100) NOT NULL,
     phone_number VARCHAR(20) NOT NULL,
     `date` DATE NOT NULL,
     `time` TIME NOT NULL,
     num_people INT NOT NULL,
     email VARCHAR(100),
     observation VARCHAR(255),
     terms_accepted BOOLEAN NOT NULL,
     `status` VARCHAR(20) NOT NULL DEFAULT 'pending',
     created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
     PRIMARY KEY(id)
);

CREATE TABLE table_spots (
    id INT AUTO_INCREMENT NOT NULL,
    designation VARCHAR(50) NOT NULL UNIQUE,
    num_seats INT NOT NULL,
	`status` VARCHAR(20) NOT NULL DEFAULT 'free',
	location VARCHAR(50) NOT NULL,
	enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

CREATE TABLE table_products (
    id INT AUTO_INCREMENT NOT NULL,
    id_category INT NOT NULL,
    `name` VARCHAR(50) NOT NULL UNIQUE,
    `description` VARCHAR(255),
    price DECIMAL(10,2) NOT NULL,
    `status` BOOLEAN NOT NULL DEFAULT TRUE,
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
	created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY(id)
);

ALTER TABLE table_orders
   MODIFY COLUMN `status` ENUM('pending', 'preparing', 'served') NOT NULL
   DEFAULT 'pending';

ALTER TABLE table_bills
   MODIFY COLUMN `status` ENUM('open', 'paid', 'cancelled') NOT NULL
   DEFAULT 'open';
   
ALTER TABLE table_reservation
   MODIFY COLUMN `status` ENUM('pending', 'confirmed', 'cancelled', 'completed') NOT NULL
   DEFAULT 'pending';
   
ALTER TABLE table_spots
   MODIFY COLUMN `status` ENUM('free', 'occupied', 'reserved') NOT NULL
   DEFAULT 'free';
   
ALTER TABLE table_users
   MODIFY COLUMN `role` ENUM('admin', 'manager', 'waiter', 'kitchen') NOT NULL
   DEFAULT 'WAITER';
  
ALTER TABLE table_orders
   DROP COLUMN unit_price;
   
ALTER TABLE table_orders
   DROP COLUMN enabled;
   
ALTER TABLE table_orders
   ADD COLUMN enabled BOOLEAN NOT NULL DEFAULT TRUE 
   AFTER observation;
   
ALTER TABLE table_bills
   DROP COLUMN total_amount;
   
-- Foreign keys

ALTER TABLE table_products
    ADD CONSTRAINT fk_table_products_table_categories
    FOREIGN KEY (id_category)
    REFERENCES table_categories (id);
    
ALTER TABLE table_orders
    ADD CONSTRAINT fk_table_orders_table_bills
    FOREIGN KEY (id_bill)
    REFERENCES table_bills (id),
    ADD CONSTRAINT fk_table_orders_table_product
    FOREIGN KEY (id_poduct)
    REFERENCES table_products (id);
    
ALTER TABLE table_bills
    ADD CONSTRAINT fk_table_bills_table_reservation
    FOREIGN KEY (id_reservation)
    REFERENCES table_reservation (id),
    ADD CONSTRAINT fk_table_bills_table_spots
    FOREIGN KEY ( id_spot)
    REFERENCES table_spots (id),
    ADD CONSTRAINT fk_table_bills_table_users
    FOREIGN KEY ( id_user)
    REFERENCES table_users (id);
    
ALTER TABLE table_reservation
    ADD CONSTRAINT fk_table_reservation_table_spots
    FOREIGN KEY (id_spot)
    REFERENCES table_spots (id);