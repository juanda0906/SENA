-- TABLA: Modalidad
INSERT INTO Modalidad (Tipo) VALUES
('Virtual'),
('Presencial'),
('Virtual'),
('Presencial');

-- TABLA: Aprendiz
INSERT INTO Aprendiz (nombre_Apr, apellidos_Apr, email_Apr) VALUES
('Carlos',  'Ramirez Torres',   'carlos.ramirez@sena.edu.co'),
('Maria',   'Lopez Gutierrez',  'maria.lopez@sena.edu.co'),
('Andres',  'Perez Castillo',   'andres.perez@sena.edu.co'),
('Luisa',   'Martinez Herrera', 'luisa.martinez@sena.edu.co'),
('Juan',    'Garcia Mendoza',   'juan.garcia@sena.edu.co');

-- TABLA: Competencia
INSERT INTO Competencia (nombre_Competencia, horas_competencia, tipo_Competencia) VALUES
('Programación Orientada a Objetos', 120, 'Tecnica'),
('Bases de Datos',                    80, 'Tecnica'),
('Inglés Técnico',                    60, 'Transversal'),
('Trabajo en Equipo',                 40, 'Transversal'),
('Desarrollo Web',                   100, 'Tecnica');

-- TABLA: Instructor
INSERT INTO Instructor (nombre_Ins, apellido_Ins, especialidad_Ins, email_Ins) VALUES
('Pedro',   'Sanchez Rios',  'Programación',   'pedro.sanchez@sena.edu.co'),
('Ana',     'Torres Molina', 'Bases de Datos', 'ana.torres@sena.edu.co'),
('Ricardo', 'Gomez Vargas',  'Inglés',         'ricardo.gomez@sena.edu.co'),
('Claudia', 'Diaz Ospina',   'Desarrollo Web', 'claudia.diaz@sena.edu.co');

-- TABLA: Programa (depende de Aprendiz y Modalidad)
INSERT INTO Programa (nombre_Programa, duracion_Mes, id_Aprendiz, id_Modalidad) VALUES
('Tecnología en Análisis y Desarrollo de Software', 24, 1, 1),
('Técnico en Programación de Software',             18, 2, 2),
('Tecnología en Gestión de Redes',                  24, 3, 1),
('Técnico en Sistemas',                             12, 4, 2);

-- TABLA: Programa_competencia (depende de Programa y Competencia)
INSERT INTO Programa_competencia (id_Programa, id_competencia) VALUES
(1, 1), -- ADSO - Programación OO
(1, 2), -- ADSO - Bases de Datos
(1, 5), -- ADSO - Desarrollo Web
(2, 1), -- Técnico Programación - Programación OO
(2, 3), -- Técnico Programación - Inglés Técnico
(3, 2), -- Redes - Bases de Datos
(3, 4), -- Redes - Trabajo en Equipo
(4, 3), -- Sistemas - Inglés Técnico
(4, 4); -- Sistemas - Trabajo en Equipo

-- TABLA: Competencia_Instructor (depende de Competencia e Instructor)
INSERT INTO Competencia_Instructor (id_competencia, id_Instructor) VALUES
(1, 1), -- Programación OO   - Pedro Sanchez
(2, 2), -- Bases de Datos    - Ana Torres
(3, 3), -- Inglés Técnico    - Ricardo Gomez
(4, 4), -- Trabajo en Equipo - Claudia Diaz
(5, 1), -- Desarrollo Web    - Pedro Sanchez
(5, 4); -- Desarrollo Web    - Claudia Diaz

-- TABLA: Ficha (depende de Aprendiz, Instructor y Programa)
INSERT INTO Ficha (id_Aprendiz, id_Instructor, id_Programa) VALUES
(1, 1, 1), -- Carlos  - Pedro   - ADSO
(2, 1, 2), -- Maria   - Pedro   - Técnico Programación
(3, 3, 3), -- Andres  - Ricardo - Redes
(4, 4, 4), -- Luisa   - Claudia - Sistemas
(5, 2, 1); -- Juan    - Ana     - ADSO