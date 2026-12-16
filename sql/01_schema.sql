USE company;
CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  city VARCHAR(60)
);
CREATE TABLE invoices (
  invoice_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  status ENUM('PAID','PENDING','CANCELLED') DEFAULT 'PENDING',
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO customers (name,email,city) VALUES
 ('Aarav Joshi','aarav@example.com','Pune'),
 ('Diya Sharma','diya@example.com','Mumbai'),
 ('Kabir Singh','kabir@example.com','Nagpur');
INSERT INTO invoices (customer_id,amount,status) VALUES
 (1,1200.00,'PAID'),(2,830.50,'PENDING'),(3,450.00,'CANCELLED');
