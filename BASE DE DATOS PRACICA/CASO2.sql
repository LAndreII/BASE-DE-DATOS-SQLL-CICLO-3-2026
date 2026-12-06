USE IE 
GO 

CREATE TABLE Alumno 
(
Id_Alummno		INT				NOT NULL	IDENTITY(1,1),
Codigo			VARCHAR(25)		NOT NULL	UNIQUE,
Nombres			VARCHAR(50)		NOT NULL,
Apellido		VARCHAR(75)		NOT NULL,
Fecha_nacimieto DATE			NOT NULL,
Correo			VARCHAR(150)	NOT NULL,
CONSTRAINT PK_Alummno	PRIMARY KEY	(Id_Alummno)
)
GO

CREATE TABLE Docente
(
Id_Docente		INT				NOT NULL	IDENTITY(1,1),
DNI				VARCHAR(25)		NOT NULL,
Nombres			VARCHAR(50)		NOT NULL,
Apellidos		VARCHAR(75)		NOT NULL,
Grado			VARCHAR(25)		NOT NULL	CHECK(Grado='Bachiller' or Grado ='Licenciado' or Grado ='Magister' or Grado='Doctor')
CONSTRAINT PK_Docente	PRIMARY KEY(Id_Docente)
)
GO

CREATE TABLE Curso
(
Id_Curso		INT				NOT NULL	IDENTITY(1,1),
Nombre			VARCHAR(25)		NOT NULL,
Numero_Creditos	INT				NOT NULL	CHECK(Numero_Creditos<7 and Numero_Creditos>0),
Ciclo			INT				NOT NULL	CHECK(Ciclo<11 and Ciclo > 0),
Id_Docente		INT				NOT NULL,
CONSTRAINT PK_Curso		PRIMARY KEY(Id_Curso)
)
GO


CREATE TABLE Matricula
(
Id_Matricula	INT				NOT NULL	IDENTITY(1,1),
Fecha_Matricula	DATE			NOT NULL,
Nota_Final		DECIMAL(4,2)	NULL		CHECK(Nota_Final >= 0 AND Nota_Final <= 20),
Periodo			VARCHAR(10)		NOT NULL,
Id_Curso		INT				NOT NULL,
Id_Alummno		INT				NOT NULL,
CONSTRAINT PK_Matricula	PRIMARY KEY(Id_Matricula),
CONSTRAINT UQ_Matricula UNIQUE (Id_Curso, Id_Alummno, Periodo),
)
GO

ALTER TABLE	Curso
ADD CONSTRAINT FK_Curso_Docente FOREIGN KEY (Id_Docente)	REFERENCES	Docente(Id_Docente);
GO

ALTER TABLE Matricula 
ADD CONSTRAINT FK_Matricula_Curso	FOREIGN KEY (Id_Curso)	REFERENCES	Curso(Id_Curso),
CONSTRAINT FK_Matricula_Alummno		FOREIGN KEY (Id_Alumno)	REFERENCES	Alummno(Id_Alumno);
GO


