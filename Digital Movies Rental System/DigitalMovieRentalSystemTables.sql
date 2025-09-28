
--Creating table section--
CREATE TABLE customers(
customer_id SERIAL PRIMARY KEY,
full_name VARCHAR(20) NOT NULL,
email VARCHAR(30) NOT NULL UNIQUE,
created_at DATE
);


CREATE TABLE movies(
movie_id SERIAL PRIMARY KEY, 
title VARCHAR(30) NOT NULL,
genre VARCHAR(30) NOT NULL,
release_year DATE NOT NULL,
availabe_copies INT NOT NULL
);


CREATE TABLE rentals(
  rental_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id),
  movie_id INT REFERENCES movies(movie_id),
  rental_date DATE NOT NULL,
  return_date DATE,
  status VARCHAR(10) NOT NULL CHECK (status IN ('RENTED', 'RETURNED'))
);


CREATE TABLE staff(
staff_id SERIAL PRIMARY KEY,
username VARCHAR(20),
role_staff VARCHAR(20),
password_hash INT NOT NULL
);



--Data Insertion section--
INSERT INTO customers (full_name, email, created_at)
VALUES ('Moa F', 'moaf@gmail.com', '2010-12-31'),
('Amandu', 'Amandu@outlook.dk', '2005-06-12'),
('MoMo', 'MoMo@gmail.com', '2015-01-10');

SELECT * FROM customers;

INSERT INTO movies (title, genre, release_year, availabe_copies)
VALUES ('Harry Potter', 'Fantasy', '2000-01-01', 500000),
('Maze Runner', 'Sci-Fi', '2006-03-12', 12000),
('Interstellar', 'Space', '2003-03-03', 75000);


INSERT INTO rentals (customer_id, movie_id, rental_date, return_date, status)
VALUES (1, 2, '2024-09-01', '2025-09-01', 'RENTED'),
(2, 3, '2024-09-02', '2025-09-02', 'RENTED');





