SELECT*FROM aprendiz WHERE nombre_Apr LIKE '%Carlos%';

SELECT id_Aprendiz, nombre_Apr, apellidos_Apr, email_Apr
FROM Aprendiz
WHERE email_Apr LIKE '%@sena.edu.co' 
AND (nombre_Apr LIKE 'C%' OR nombre_Apr LIKE 'M%');

SELECT * FROM competencia
WHERE tipo_Competencia = 'Técnica' AND horas_competencia > 150;

SELECT * FROM aprendiz
WHERE nombre_Apr = 'Carlos' OR nombre_Apr = 'Luisa';