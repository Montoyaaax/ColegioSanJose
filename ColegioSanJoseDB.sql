CREATE DATABASE ColegioSanJoseDB;
GO

USE ColegioSanJoseDB
GO

CREATE TABLE Alumno
(
AlumnoId INT PRIMARY KEY IDENTITY (1,1),
Nombre VARCHAR(50) NOT NULL,
Apellido VARCHAR(50) NOT NULL,
FechaNacimiento DATE NOT NULL,
Grado VARCHAR(20) NOT NULL
);

CREATE TABLE Materia
(
MateriaId INT PRIMARY KEY IDENTITY (1,1),
NombreMateria VARCHAR(100) NOT NULL,
Docente VARCHAR(100) NOT NULL
);

CREATE TABLE Expediente
(
ExpedienteId INT PRIMARY KEY IDENTITY (1,1),
AlumnoId INT NOT NULL,
MateriaId INT NOT NULL,
NotaFinal DECIMAL(5,2) NOT NULL,
Observaciones VARCHAR(255),

CONSTRAINT FK_Alumno FOREIGN KEY (AlumnoId)
REFERENCES Alumno(AlumnoId)
ON DELETE CASCADE,

CONSTRAINT FK_Materia FOREIGN KEY (MateriaId)
REFERENCES Materia(MateriaId)
ON DELETE CASCADE 
);


INSERT INTO Alumno (Nombre, Apellido, FechaNacimiento, Grado)
VALUES
('Juan', 'Perez', '2004-12-15','9°'),
('Maria','Hernandez','2005-08-12','7°');


INSERT INTO Materia (NombreMateria, Docente)
VALUES
('Sociales','Lic. Lopez'),
('Lenguaje','Lic. Amaya');

INSERT INTO Expediente (AlumnoId, MateriaId, NotaFinal, Observaciones)
VALUES
(1,1,8.5,'Buen desempeño'),
(1,2,9.2,'Puede mejorar'),
(2,1,7.8,'Excelente');