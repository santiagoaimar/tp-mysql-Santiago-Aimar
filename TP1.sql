--Ejercicio 1 – Crear Base de Datos
--Crear una base de datos llamada veterinaria_patitas_felices.

--Ejercicio 2 – Crear tabla duenos
CREATE TABLE duenos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(100)
);

--Ejercicio 3 – Crear tabla mascotas
CREATE TABLE mascotas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE,
    id_dueno INT,
    FOREIGN KEY (id_dueno) REFERENCES duenos(id)
);

--Ejercicio 4 – Crear tabla veterinarios
CREATE TABLE veterinarios (
id INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(50) NOT NULL,
apellido VARCHAR(50) NOT NULL,
matricula VARCHAR(50) NOT NULL UNIQUE,
especialidad VARCHAR(50) NOT NULL
);

--Ejercicio 5 – Crear tabla historial_clinico
CREATE TABLE historial_clinico(
id INT PRIMARY KEY AUTO_INCREMENT,
id_mascota INT,
FOREIGN KEY (id_mascota) REFERENCES mascotas(id),
id_veterinario INT,
FOREIGN KEY (id_veterinario) REFERENCES veterinarios(id),
fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
descripcion VARCHAR(250) NOT NULL
);

--Ejercicio 6 – Insertar registros

--Creación de registros de duenos
INSERT INTO duenos(nombre, apellido, telefono, direccion) 
VALUES ("Kevin", "Sodero", "3492-012345", "Bv. Santa Fe 2300");

INSERT INTO duenos(nombre, apellido, telefono, direccion) 
VALUES ("Nicolas", "Muller", "3492-054321", "Rivadavia 1521");

INSERT INTO duenos(nombre, apellido, telefono, direccion) 
VALUES ("Bruno", "Conti", "3492-637036", "Sarmiento 1298");

--Creación de registros de mascotas
INSERT INTO mascotas(nombre, especie, fecha_nacimiento, id_dueno) 
VALUES ("Ciri", "Gato", "2020-05-12", 2);

INSERT INTO mascotas(nombre, especie, fecha_nacimiento, id_dueno) 
VALUES ("Benji", "Perro", "2024-01-19", 1);

INSERT INTO mascotas(nombre, especie, fecha_nacimiento, id_dueno) 
VALUES ("Sonic", "Erizo", "1999-02-16", 3);

--Creación de registros de veterinarios
INSERT INTO veterinarios (nombre, apellido, matricula, especialidad)
VALUES ("Fabio", "Picco", "0001", "Cardiología");

INSERT INTO veterinarios (nombre, apellido, matricula, especialidad)
VALUES ("María", "Gómez", "0025", "Dermatología");

--Creación de registro de historial clinico
INSERT INTO historial_clinico (id_mascota, id_veterinario, fecha_registro, descripcion)
VALUES (1, 2, NOW(), "Tumor en oreja derecha, requiere intervención quirúrgica");

INSERT INTO historial_clinico (id_mascota, id_veterinario, fecha_registro, descripcion)
VALUES (2, 1, NOW(), "Soplo cardíaco leve");

INSERT INTO historial_clinico (id_mascota, id_veterinario, fecha_registro, descripcion)
VALUES (3, 2, NOW(), "Dermatitis alérgica crónica");

--Ejercicio 7 – Actualizar registros

--Cambiar la dirección de un dueño por ID
UPDATE duenos SET direccion = "Av Belgrano 1299" WHERE id = 2;

--Actualizar la especialidad de un veterinario por ID
UPDATE veterinarios SET especialidad = "Neurología" WHERE id = 1;

--Editar la descripción de un historial clínico por ID
UPDATE historial_clinico SET descripcion = "El tumor fue retirado correctamente" WHERE id = 1;

--Ejercicio 8 – Eliminar registros

--Eliminar una mascota por nombre
DELETE FROM historial_clinico
WHERE id_mascota = 1;

DELETE FROM mascotas
WHERE nombre = "Ciri";

-- Verificar que se eliminen automáticamente los registros del historial clínico asociados
SELECT *
FROM mascotas
WHERE id = 1;

SELECT * FROM historial_clinico;

--Ejercicio 9 – JOIN simple

--Nombre de la mascota + Especie + Dueño 
SELECT m.nombre, m.especie, d.nombre AS duenos 
FROM mascotas AS m 
JOIN duenos AS d 
ON m.id = d.id;

--Ejercicio 10 – JOIN múltiple con historial

SELECT m.nombre AS nombre_mascota, m.especie AS especie_mascota, 
CONCAT(d.nombre, ' ', d.apellido) AS nombre_dueno, 
CONCAT(v.nombre,' ', v.apellido) AS nombre_veterinario, h.fecha_registro, h.descripcion 
FROM historial_clinico AS h 
JOIN mascotas AS m 
ON h.id_mascota = m.id 
JOIN duenos AS d 
ON m.id_dueno = d.id 
JOIN veterinarios AS v 
ON h.id_veterinario = v.id;