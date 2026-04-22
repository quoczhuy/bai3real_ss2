CREATE TABLE customers(
    id INT PRIMARY KEY AUTO_INCREMENT, 
    name VARCHAR(100) UNIQUE NOT NULL,
    phonenumber VARCHAR(15),          
    email VARCHAR(100) UNIQUE
);

CREATE TABLE orders(
    id INT PRIMARY KEY AUTO_INCREMENT,
    dateOrder DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    customer_id INT NOT NULL,                   
    CONSTRAINT fk_customer_order 
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
SELECT * FROM customers;
SELECT * FROM orders;