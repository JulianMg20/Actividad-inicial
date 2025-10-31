CREATE DATABASE  Transmilenio;

USE Transmilenio;

CREATE TABLE conductores (
    id_conductor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    cedula VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    licencia VARCHAR(20),
    fecha DATE
);

CREATE TABLE buses (
    id_bus INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    capacidad INT NOT NULL,
    tipo VARCHAR(50)
);

CREATE TABLE cronogramas (
    id_cronograma INT AUTO_INCREMENT PRIMARY KEY,
    codigo_ruta VARCHAR(10) NOT NULL,
    nombre_ruta VARCHAR(100),
    origen VARCHAR(100),
    destino VARCHAR(100),
    horario VARCHAR(100)
);

CREATE TABLE rutas (
    id_ruta INT AUTO_INCREMENT PRIMARY KEY,
    nombre_ruta VARCHAR(100) NOT NULL,
    codigo VARCHAR(10) UNIQUE,
    distancia_km DECIMAL(5,2)
);

CREATE TABLE estaciones (
    id_estacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_estacion VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(100)
);

CREATE TABLE accidentes (
    id_accidente INT AUTO_INCREMENT PRIMARY KEY,
    id_conductor INT NOT NULL,
    id_bus INT NOT NULL,
    gravedad VARCHAR(80) NOT NULL,
    fecha_accidente DATE NOT NULL,
    FOREIGN KEY (id_bus) REFERENCES buses(id_bus),
    FOREIGN KEY (id_conductor) REFERENCES conductores(id_conductor)
);

CREATE TABLE rutas_estaciones (
    id_ruta_estacion INT AUTO_INCREMENT PRIMARY KEY,
    id_ruta INT NOT NULL,
    id_estacion INT NOT NULL,
    FOREIGN KEY (id_ruta) REFERENCES rutas(id_ruta),
    FOREIGN KEY (id_estacion) REFERENCES estaciones(id_estacion)
);

CREATE TABLE turnos (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    id_conductor INT NOT NULL,
    id_bus INT NOT NULL,
    turno VARCHAR(70),
    FOREIGN KEY (id_conductor) REFERENCES conductores(id_conductor),
    FOREIGN KEY (id_bus) REFERENCES buses(id_bus)
);

CREATE TABLE tarjetas (
    id_tarjeta INT AUTO_INCREMENT PRIMARY KEY,
    numero_tarjeta VARCHAR(20) NOT NULL UNIQUE,
    saldo INT DEFAULT 0,
    fecha_creacion DATE NOT NULL
);

CREATE TABLE viajes (
    id_viaje INT AUTO_INCREMENT PRIMARY KEY,
    id_bus INT NOT NULL,
    id_conductor INT NOT NULL,
    id_ruta INT NOT NULL,
    fecha DATE NOT NULL,
    hora_salida TIME,
    hora_llegada TIME,
    FOREIGN KEY (id_bus) REFERENCES buses(id_bus),
    FOREIGN KEY (id_conductor) REFERENCES conductores(id_conductor),
    FOREIGN KEY (id_ruta) REFERENCES rutas(id_ruta)
);


INSERT INTO conductores VALUES
('011','Jorge Arias','1234567', '31058456787','C3','2025-10-29'),
('012','Andres Llinas','12345678','3123546373','C4','2025-10-29'),
('013','Juan Moreno', '0987654321', '3224435687', 'C3', '2025-10-29'),
('014','Luis Delgado', '987654321','3500009872','C3', '2025-10-29');

INSERT INTO buses VALUES
('01','ABC123', '135', 'Articulado'),
('02','ABC000', '160', 'Biarticulado'),
('03','CBA321',' 80', 'Padron'),
('04','BCA321','135', 'Articulado'); 

INSERT INTO Cronograma VALUES
('001','C19', 'Portal Suba – Banderas', 'Banderas - Portal Suba','L-S'),
('002','G42', '7 de Agosto – San Mateo–C.C. Unisur', 'San Mateo – C.C. Unisur -7 de Agosto','D-F'),
('003','3', 'Portal Tunal – Corferias', 'Corferias – Portal Tunal','L-S'),
('004','B23', 'Portal El Dorado - Alcala', 'Alcala -Portal El Dorado','L-D');

INSERT INTO estaciones VALUES
('Portal Suba', 'AVENIDA CALLE 145 104'),
('Banderas', 'AVENIDA DE LAS AMERICAS CARRERA 78A.'),
('7 de Agosto', 'Av. Norte-Quito-Sur con Calle 63G '),
('Portal Tunal', 'AVENIDA CALLE 56A SUR No. 24.');

INSERT INTO accidentes  VALUES
('2A', 014, 'Leve', '2025-06-15'),
('4A', 011, 'Moderado', '2025-07-20'),
('3A', 013, 'Moderado', '2025-09-21');

INSERT INTO rutas_estaciones  VALUES
('A1', '001','011','01','2025-10-30'),  
('A1', '002','012','04','2025-11-02'),  
('B2', '002','013','04','2025-10-30'),  
('B2', '001','014','03','2025-11-01'),  
('C3', '003','012','02','2025-10-31'),  
('C3', '004','013','03','2025-10-31');  

INSERT INTO turnos  VALUES
('A1', '011','01','MAÑANA'),  
('A1', '014','02','TARDE'),  
('A2', '013','03','NOCHE'),  
('A2', '012','04','MAÑANA'),  
('M3', '014','01','NOCHE'),  
('M3', '011','02','NOCHE');  

INSERT INTO tarjetas VALUES
('100200300', 2500.00, '2025-07-30'),
('200300400', 5000.00, '2025-08-28'),
('300400500', 1500.00, '2025-09-20');

INSERT INTO viajes VALUES
(111, 01, 011, '2025-10-30', '08:00:00', '10:30:00'),
(222, 02, 012, '2025-10-30', '09:00:00', '11:15:00'),
(333, 03, 013, '2025-10-31', '16:45:00', '18:00:00'),
(444, 04, 014, '2025-10-31', '03:00:00', '04:20:00');
