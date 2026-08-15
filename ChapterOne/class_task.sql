	CREATE DATABASE Ecommerce_store;
CREATE TABLE users(
	user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    user_password VARCHAR(100) NOT NULL,
    email VARCHAR(250) UNIQUE,
    is_logged_in BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE PRODUCTS(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    quantity INT,
    product_description VARCHAR(500) NOT NULL,
    price DECIMAL(10,2)  NOT NULL,
    expiry_date DATE NOT NULL
);


CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
    
);    
   







