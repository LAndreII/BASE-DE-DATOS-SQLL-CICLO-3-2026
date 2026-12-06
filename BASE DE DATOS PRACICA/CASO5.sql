USE PowerFit
GO 

CREATE TABLE Socio
(
Id_Socio				INT				NOT NULL		IDENTITY(1,1),
Dni						VARCHAR(20)		NOT NULL		UNIQUE,
Nombres					VARCHAR(50)		NOT NULL,
Apellidos				VARCHAR(75)		NOT NULL,
Telefono				VARCHAR(20)		NOT NULL,
Fecha_Registro			DATE			NOT NULL	DEFAULT GETDATE(),
CONSTRAINT	PK_Socio	PRIMARY KEY	(Id_Socio)
)
GO


CREATE TABLE Planes	
(
Id_Planes				INT				NOT NULL			IDENTITY(1,1),
Tipo					VARCHAR(20)		NOT NULL			CHECK(Tipo IN ('Mensual','Trimestral','Anual')),
Precio					DECIMAL(8,2)	NOT NULL,
Duracion				INT				NOT NULL,
CONSTRAINT	PK_Planes	PRIMARY KEY (Id_Planes)
)
GO

CREATE TABLE Suscripciones
(
Id_Suscripciones		INT				NOT NULL			IDENTITY(1,1),
Fecha_I					DATE			NOT NULL,
Fecha_F					DATE			NOT NULL,
Monto					DECIMAL(8,2)	NOT NULL,
Estado					VARCHAR(25)		NOT NULL			CHECK(Estado IN ('Vigente', 'Vencida','Congelada')),
Id_Socio				INT				NOT NULL,
Id_Planes				INT				NOT NULL,
CONSTRAINT	CHK_Fechas_Valida	CHECK(Fecha_F>Fecha_I),
CONSTRAINT PK_Suscripciones		PRIMARY KEY(Id_Suscripciones)
)
GO

CREATE TABLE Entrenador 
(
Id_Entrenador			INT				NOT NULL			IDENTITY(1,1),
Dni						VARCHAR(25)		NOT NULL			UNIQUE,
Nombre					VARCHAR(50)		NOT NULL,
Especialidad			VARCHAR(25)		NOT NULL			CHECK(Especialidad IN('Spinning','Yoga','Pesas')),
CONSTRAINT PK_Entrenador		PRIMARY KEY(Id_Entrenador)
)
GO

CREATE TABLE Clase
(
Id_Clase				INT				NOT NULL			IDENTITY(1,1),
Dia						DATE			NOT NULL,
Hora					DATETIME		NOT NULL,
Cupo_Maximo				INT				NOT NULL			CHECK(Cupo_Maximo>0),
Id_Entrenador			INT				NOT NULL,	
CONSTRAINT PK_Clase				PRIMARY KEY(Id_Clase)
)
GO

CREATE TABLE Clases
(
Id_Clases				INT				NOT NULL			IDENTITY (1,1),
Asistencia				VARCHAR(25)		NOT NULL,
Id_Clase				INT				NOT NULL,
Id_Socio				INT				NOT NULL,	
CONSTRAINT PK_Clases			PRIMARY KEY(Id_Clases),
CONSTRAINT UQ_Clases			UNIQUE(Id_Clase,Id_Socio)
)

ALTER TABLE Suscripciones
ADD CONSTRAINT FK_Suscripciones_Socio	FOREIGN KEY (Id_Socio)	REFERENCES Socio(Id_Socio),
CONSTRAINT	FK_Suscripciones_Planes		FOREIGN KEY (Id_Planes)	REFERENCES	Planes(Id_Planes);
GO

ALTER TABLE Clase
ADD CONSTRAINT FK_Clase_Entrenador FOREIGN KEY	(Id_Entrenador)	REFERENCES	Entrenador(Id_Entrenador);
GO

ALTER TABLE Clases
ADD CONSTRAINT FK_Clases_Clase		FOREIGN KEY	(Id_Clase)		REFERENCES	Clase(Id_Clase),
CONSTRAINT	FK_Clases_Socio			FOREIGN KEY (Id_Socio)		REFERENCES	Socio(Id_Socio);
GO

