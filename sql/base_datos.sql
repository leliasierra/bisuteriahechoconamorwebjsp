-- Base de datos para Bisutería Hecha con Amor
-- MySQL

CREATE DATABASE IF NOT EXISTS laboratoriosql;
USE laboratoriosql;

-- Tabla de clientes
CREATE TABLE IF NOT EXISTS clientes (
    idcliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertar datos de prueba
INSERT INTO clientes (nombre, correo, password, telefono) VALUES 
('Maria Garcia', 'maria@email.com', 'password123', '3001234567'),
('Ana Lopez', 'ana@email.com', 'password456', '3002345678'),
('Carlos Rodriguez', 'carlos@email.com', 'password789', '3003456789');
