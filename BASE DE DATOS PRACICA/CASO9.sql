USE Pacifico_Sur
GO
CREATE TABLE Curso
(
Id_Curso					INT				NOT NULL		IDENTITY(1,1),
Codigo						VARCHAR(25)		NOT NULL		UNIQUE,
Nombre						VARCHAR(50)		NOT NULL		,
Creditos					INT				NOT NULL		CHECK(Creditos>0),
Prerequisito				INT				NULL		,
CONSTRAINT CK_Curso		CHECK(Id_Curso<>Prerequisito),
CONSTRAINT	PK_Curso	PRIMARY KEY	(Id_Curso)
)
GO

CREATE TABLE Docente
(
Id_Docente					INT				NOT NULL		IDENTITY(1,1),
Dni							VARCHAR(25)		NOT NULL		UNIQUE,
Nombres						VARCHAR(50)		NOT NULL		,
Departamento				VARCHAR(50)		NOT NULL		,
CONSTRAINT PK_Docente	PRIMARY KEY (Id_Docente)
)
GO

CREATE TABLE Seccion
(
Id_Seccion					INT				NOT NULL		IDENTITY(1,1),
Id_Curso					INT				NOT NULL		,
Semestre					VARCHAR(25)		NOT NULL		,
Id_Docente					INT				NOT NULL		,
Codigo						VARCHAR(25)		NOT NULL		,
Aula						VARCHAR(10)		NOT NULL		,
Cupo_Max					INT				NOT NULL		,
CONSTRAINT	PK_Seccion		PRIMARY KEY (Id_Seccion)
)
GO

CREATE TABLE Estudiante
(
Id_Estudiante				INT				NOT NULL		IDENTITY(1,1),
Codigo						VARCHAR(25)		NOT NULL		,
Nombres						VARCHAR(50)		NOT NULL		,
Apellidos					VARCHAR(75)		NOT NULL		,
Carrera						VARCHAR(75)		NOT NULL		,
CONSTRAINT PK_Estudiante PRIMARY KEY (Id_Estudiante)
)
GO

CREATE TABLE Inscripcion
(
Id_Inscripcion				INT				NOT NULL		IDENTITY(1,1),
Fecha_Incripcion			DATE			NOT NULL		,
Nota_Final					DECIMAL(4,2)	NULL			CHECK(Nota_Final>=0 and Nota_Final<=20),
Condicion					VARCHAR(50)		NOT NULL		CHECK(Condicion IN('APROBADO','DESAPROBADO','RETIRADO')),
Id_Estudiante				INT				NOT NULL		,
Id_Seccion					INT				NOT NULL		,
CONSTRAINT	UQ_Inscripcion	UNIQUE(Id_Estudiante,Id_Seccion),
CONSTRAINT PK_Inscripcion	PRIMARY KEY (Id_Inscripcion)
)
GO

ALTER TABLE Curso
ADD CONSTRAINT FK_Curso_Prerequisito FOREIGN KEY (Prerequisito) REFERENCES Curso(Id_Curso);
GO

ALTER TABLE Seccion
ADD CONSTRAINT	FK_Seccion_Curso	FOREIGN KEY (Id_Curso)	REFERENCES	Curso(Id_Curso),
CONSTRAINT		FK_Seccion_Docente	FOREIGN KEY	(Id_Docente)REFERENCES	Docente(Id_Docente);
GO

ALTER TABLE Inscripcion
ADD CONSTRAINT	FK_Inscripcion_Estudiante		FOREIGN KEY	(Id_Estudiante)	REFERENCES Estudiante(Id_Estudiante),
CONSTRAINT		FK_Inscripcion_Seccion			FOREIGN	KEY	(Id_Seccion)	REFERENCES	Seccion(Id_Seccion);

