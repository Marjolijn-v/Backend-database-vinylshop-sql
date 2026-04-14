DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS album_artist;
DROP TABLE IF EXISTS stock;
DROP TABLE IF EXISTS album_cover;
DROP TABLE IF EXISTS album;
DROP TABLE IF EXISTS artist;
DROP TABLE IF EXISTS publisher;
DROP TABLE IF EXISTS genre;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS users;

CREATE TABLE users ( 
id SERIAL PRIMARY KEY, 
username VARCHAR(100) NOT NULL UNIQUE, 
password VARCHAR(100) NOT NULL, 
email VARCHAR(255) NOT NULL UNIQUE 
);

CREATE TABLE roles ( 
id SERIAL PRIMARY KEY, 
rolename VARCHAR(100) 
); 

CREATE TABLE genre ( 
id SERIAL PRIMARY KEY, 
name VARCHAR(100), 
description TEXT 
); 

CREATE TABLE publisher ( 
id SERIAL PRIMARY KEY, 
name VARCHAR(255), 
address VARCHAR(255), 
contact_details VARCHAR(255) 
); 

CREATE TABLE album ( 
id SERIAL PRIMARY KEY, 
title VARCHAR(255), 
release_year INTEGER, 
publisher_id INTEGER NOT NULL, 
FOREIGN KEY (publisher_id) REFERENCES publisher(id), 
genre_id INTEGER NOT NULL, 
FOREIGN KEY (genre_id) REFERENCES genre(id) 
); 

CREATE TABLE artist ( 
id SERIAL PRIMARY KEY, 
name VARCHAR(255), 
biography TEXT 
); 

CREATE TABLE album_cover ( 
id SERIAL PRIMARY KEY, 
picture_data VARCHAR(255), 
description TEXT, 
content_type VARCHAR(255), 
file_name VARCHAR(255), 
album_id INTEGER NOT NULL UNIQUE, 
FOREIGN KEY (album_id) REFERENCES album(id) 
); 

CREATE TABLE stock ( 
id SERIAL PRIMARY KEY, 
condition VARCHAR(255), 
price DECIMAL(10,2), 
album_id INTEGER NOT NULL, 
FOREIGN KEY (album_id) REFERENCES album(id) 
); 

CREATE TABLE album_artist ( 
album_id INTEGER NOT NULL, 
artist_id INTEGER NOT NULL, 
PRIMARY KEY (album_id, artist_id), 
FOREIGN KEY (album_id) REFERENCES album(id), 
FOREIGN KEY (artist_id) REFERENCES artist(id) 
); 

CREATE TABLE users_roles ( 
users_id INTEGER NOT NULL, 
roles_id INTEGER NOT NULL, 
PRIMARY KEY (users_id, roles_id), 
FOREIGN KEY (users_id) REFERENCES users(id), 
FOREIGN KEY (roles_id) REFERENCES roles(id) 
); 

INSERT INTO genre (name, description) VALUES 
('Rock', 'Rock muziek'), 
('Pop', 'Pop muziek'), 
('Jazz', 'Jazz muziek'); 

INSERT INTO publisher (name, address, contact_details) VALUES 
('Sony Music', 'Amsterdam', 'sony@email.com'), 
('Universal Music', 'Rotterdam', 'universal@email.com'), 
('Dox Records', 'Amsterdam', 'doxrecords@email.com'); 

INSERT INTO artist (name, biography) VALUES 
('Bruce Springsteen', 'American singer, songwriter, and musician. Nicknamed "the Boss"'), 
('Taylor Swift', 'American singer-songwriter. Fans are called Swifties'), 
('New Cool Collective', 'It all started in 1993 in the Amsterdam based Soul Kitchen where Benjamin Herman and DJ Graham B collaborated'), 
('Eefje de Visser', 'Dutch singer-songwriter'); 

INSERT INTO album (title, release_year, publisher_id, genre_id) VALUES 
('Born to Run', 1975, 1, 1), 
('1989', 2014, 2, 2), 
('Electric Monkey Sessions', 2014, 3, 3), 
('Bitterzoet', 2020, 1, 2), 
('Electric Nebraska', 2025, 1, 1); 

INSERT INTO album_cover (picture_data, description, content_type, file_name, album_id) VALUES 
('data1', 'Album cover Born to Run', 'image/png', 'borntorun.png', 1), 
('data2', 'Album cover 1989', 'image/png', '1989.png', 2), 
('data3', 'Album cover Electric Monkey Sessions', 'image/png', 'ems.png', 3), 
('data4', 'Album cover Bitterzoet', 'image/png', 'bitterzoet.png', 4), 
('data5', 'Album cover Electric Nebraska', 'image/png', 'electricnebraska.png', 5); 

INSERT INTO stock (condition, price, album_id) VALUES 
('New', 19.99, 1), 
('Used', 9.99, 1), 
('New', 14.99, 2), 
('Used', 9.99, 2), 
('New', 17.99, 3), 
('New', 19.99, 4), 
('New', 24.99, 5); 

INSERT INTO album_artist (album_id, artist_id) VALUES 
(1, 1), 
(2, 2), 
(3, 3), 
(4, 4), 
(5, 1); 

INSERT INTO users (username, password, email) VALUES 
('admin', 'admin123', 'admin@email.com'), 
('user1', 'password1', 'user1@email.com'); 

INSERT INTO roles (rolename) VALUES 
('ADMIN'), 
('USER'); 

INSERT INTO users_roles (users_id, roles_id) VALUES 
(1, 1), 
(2, 2);

SELECT * FROM album;
SELECT * FROM genre;
SELECT * FROM publisher;

SELECT * FROM album WHERE id=3;

SELECT a.title, a.release_year, g.name AS genre, p.name AS publisher
FROM album a
JOIN genre g ON a.genre_id = g.id
JOIN publisher p ON a.publisher_id = p.id;


