CREATE DATABASE IF NOT EXISTS sena;
USE sena;

CREATE TABLE Modalidad (
    id_Modalidad INT PRIMARY KEY AUTO_INCREMENT,
    Tipo         ENUM('Virtual', 'Presencial') NOT NULL
);

CREATE TABLE Aprendiz (
    id_Aprendiz   INT PRIMARY KEY AUTO_INCREMENT,
    nombre_Apr    VARCHAR(100) NOT NULL,
    apellidos_Apr VARCHAR(100) NOT NULL,
    email_Apr     VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Competencia (
    id_competencia     INT PRIMARY KEY AUTO_INCREMENT,
    nombre_Competencia VARCHAR(100) NOT NULL,
    horas_competencia  INT NOT NULL,
    tipo_Competencia   VARCHAR(50) NOT NULL
);

CREATE TABLE Instructor (
    id_Instructor    INT PRIMARY KEY AUTO_INCREMENT,
    nombre_Ins       VARCHAR(100) NOT NULL,
    apellido_Ins     VARCHAR(100) NOT NULL,
    especialidad_Ins VARCHAR(100) NOT NULL,
    email_Ins        VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Programa (
    id_Programa     INT PRIMARY KEY AUTO_INCREMENT,
    nombre_Programa VARCHAR(100) NOT NULL,
    duracion_Mes    INT NOT NULL,
    id_Aprendiz     INT NOT NULL,
    id_Modalidad    INT NOT NULL,
    
    CONSTRAINT fk_programa_aprendiz  
    FOREIGN KEY (id_Aprendiz)
	REFERENCES Aprendiz(id_Aprendiz),
    
    CONSTRAINT fk_programa_modalidad 
    FOREIGN KEY (id_Modalidad)
	REFERENCES Modalidad(id_Modalidad)
);

CREATE TABLE Programa_competencia (
    id_Programa_Competencia INT PRIMARY KEY AUTO_INCREMENT,
    id_Programa    INT NOT NULL,
    id_competencia INT NOT NULL,
    
    CONSTRAINT fk_pc_programa    
    FOREIGN KEY (id_Programa)
	REFERENCES Programa(id_Programa),
    
    CONSTRAINT fk_pc_competencia 
    FOREIGN KEY (id_competencia)
	REFERENCES Competencia(id_competencia)
);

CREATE TABLE Competencia_Instructor (
    id_ComIns      INT PRIMARY KEY AUTO_INCREMENT,
    id_competencia INT NOT NULL,
    id_Instructor  INT NOT NULL,
    
    CONSTRAINT fk_ci_competencia 
    FOREIGN KEY (id_competencia)
	REFERENCES Competencia(id_competencia),
    
    CONSTRAINT fk_ci_instructor  
    FOREIGN KEY (id_Instructor)
	REFERENCES Instructor(id_Instructor)
);

CREATE TABLE Ficha (
    id_Ficha INT PRIMARY KEY AUTO_INCREMENT,
    id_Aprendiz   INT NOT NULL,
    id_Instructor INT NOT NULL,
    id_Programa   INT NOT NULL,
    
    
    CONSTRAINT fk_ficha_aprendiz   
    FOREIGN KEY (id_Aprendiz)
	REFERENCES Aprendiz(id_Aprendiz),
    
    CONSTRAINT fk_ficha_instructor 
    FOREIGN KEY (id_Instructor)
	REFERENCES Instructor(id_Instructor),
    
    CONSTRAINT fk_ficha_programa
    FOREIGN KEY (id_Programa)
	REFERENCES Programa(id_Programa)
);