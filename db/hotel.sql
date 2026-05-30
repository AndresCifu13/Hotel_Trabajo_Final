CREATE DATABASE IF NOT EXISTS hotel CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE hotel;

CREATE TABLE IF NOT EXISTS rol (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL
);
INSERT INTO rol (id, nombre) VALUES (1,'Administrador') ON DUPLICATE KEY UPDATE nombre=VALUES(nombre);
INSERT INTO rol (id, nombre) VALUES (2,'Cliente') ON DUPLICATE KEY UPDATE nombre=VALUES(nombre);

CREATE TABLE IF NOT EXISTS usuario (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(200) NOT NULL,
  telefono VARCHAR(50),
  documento VARCHAR(50),
  id_rol INT NOT NULL,
  FOREIGN KEY (id_rol) REFERENCES rol(id)
);

-- admin@hotel.com / admin123
INSERT INTO usuario (id,nombre,email,password_hash,telefono,documento,id_rol) VALUES
(1,'Administrador','admin@hotel.com','$2a$10$ZfIx8p7.6UqI5dA5B4mKxOJvRRNn1yXfVRoFJYoeVhRcB0ycdJ0Bi','3100000000','0001',1)
ON DUPLICATE KEY UPDATE email=VALUES(email);

CREATE TABLE IF NOT EXISTS habitacion (
  id INT AUTO_INCREMENT PRIMARY KEY,
  numero VARCHAR(10) NOT NULL,
  tipo VARCHAR(100) NOT NULL,
  capacidad INT NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  descripcion TEXT,
  estado VARCHAR(20) DEFAULT 'Disponible'
);

INSERT INTO habitacion (numero,tipo,capacidad,precio,descripcion,estado) VALUES
('101','Individual',1,120000,'Sencilla con baño','Disponible'),
('102','Doble',2,180000,'Doble con TV y WiFi','Disponible'),
('201','Suite',4,350000,'Suite con sala y vista','Disponible')
ON DUPLICATE KEY UPDATE precio=VALUES(precio);

CREATE TABLE IF NOT EXISTS reserva (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  id_habitacion INT NOT NULL,
  fecha_entrada DATE NOT NULL,
  fecha_salida DATE NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  fecha_reserva TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_usuario) REFERENCES usuario(id),
  FOREIGN KEY (id_habitacion) REFERENCES habitacion(id)
);
