USE Clinica_San_Rafael
GO


CREATE TABLE Paciente
(
Id_Paciente			INT			NOT NULL	IDENTITY(1,1),
Dni					INT			NOT NULL	UNIQUE,
Nombres				VARCHAR(50)	NOT NULL,
Apellidos			VARCHAR(75)	NOT NULL,
Fecha_Nacimiento	DATE		NOT NULL,
Telefono			VARCHAR(15)			NOT NULL,
Seguro				VARCHAR(25)	NOT NULL	CHECK(Seguro ='Ninguno'	or Seguro = 'Estatal' or Seguro = 'Privado'),
CONSTRAINT PK_Paciente PRIMARY KEY	(Id_Paciente)
)
GO

CREATE TABLE Medico
(
Id_Medico			INT			NOT NULL	IDENTITY(1,1),
Nr_Colegiatura		INT			NOT NULL	UNIQUE,
Nombres				VARCHAR(50)	NOT NULL,
Apellidos			VARCHAR(75)	NOT NULL,
Id_Especialidad		INT			NOT NULL,
CONSTRAINT PK_Medico	PRIMARY KEY (Id_Medico)
)
GO

CREATE TABLE Especialidad
(
Id_Especialidad		INT			NOT NULL	IDENTITY(1,1),
Tipo				VARCHAR(50)	NOT NULL,
CONSTRAINT	PK_Especialidad	PRIMARY KEY(Id_Especialidad)
)
GO

CREATE TABLE Cita
(
Id_Cita				INT			NOT NULL	IDENTITY(1,1),
Fecha				DATE		NOT NULL,
Hora				DATETIME	NOT NULL,
Motivo				VARCHAR(100)NOT	NULL,
Estado				VARCHAR(25)	NOT NULL	CHECK(Estado='Pendiente'or Estado='Atendida' or Estado = 'Cancelada'),
Id_Medico			INT			NOT NULL,
Id_Paciente			INT			NOT NULL,
CONSTRAINT	PK_Cita			PRIMARY KEY(Id_Cita),
CONSTRAINT UQ_Cita	UNIQUE(Fecha,Hora,Id_Medico)
)
GO

CREATE TABLE Consulta
(
Id_Consulta			INT			NOT NULL	IDENTITY(1,1),
Diagnostico			VARCHAR(150)NOT NULL,
Costo				DECIMAL(8,2)			NOT NULL,
Id_Cita			INT			NOT NULL,
CONSTRAINT PK_Consulta		PRIMARY KEY(Id_Consulta)
)
GO

CREATE TABLE	Catalogo_Examen
(
Id_Catalogo_Examen			INT			NOT NULL,
Tipo				VARCHAR(50)	NOT NULL,
CONSTRAINT PK_Examen	PRIMARY KEY (Id_Catalogo_Examen)
)
GO

CREATE TABLE Consulta_Examen
(
Id_Consulta_Examen			INT			NOT NULL,
Precio				DECIMAL(8,2)		NOT NULL,
Resultado			VARCHAR(150)NULL,
Id_Consulta			INT			NOT NULL,
Id_Examen			INT			NOT NULL,
CONSTRAINT PK_Catalogo	PRIMARY KEY (Id_Consulta_Examen)
)
GO

ALTER TABLE Medico
ADD CONSTRAINT FK_Medico_Especialidad FOREIGN KEY	(Id_Especialidad)	REFERENCES	Especialidad(Id_Especialdad);
GO

ALTER TABLE Cita
ADD CONSTRAINT FK_Cita_Medico	FOREIGN KEY	(Id_Medico)		REFERENCES	Medico(Id_Medico),
CONSTRAINT FK_Cita_Paciente		FOREIGN KEY(Id_Paciente)	REFERENCES	Paciente(Id_Paciente);
GO

ALTER TABLE Consulta
ADD CONSTRAINT FK_Consulta_Cita	FOREIGN KEY(Id_Cita)		REFERENCES	Cita(Id_Cita);
GO

ALTER TABLE Consulta_Examen
ADD CONSTRAINT FK_ConsultaExamen_Consulta	FOREIGN KEY(Id_Consulta)REFERENCES	Consulta(Id_Consulta),
CONSTRAINT FK_ConsultaExamen_Examen		FOREIGN KEY(Id_Examen)	REFERENCES	Catalogo_Examen(Id_Examen);
GO


