
USE Biblioteca
GO

CREATE TABLE Socio
(
Id_Socio	INT				NOT NULL	IDENTITY (1,1),
DNI			CHAR(8)			NOT NULL	UNIQUE,	
Nombres		VARCHAR(50)		NOT NULL,
Apellidos	VARCHAR(100)	NOT NULL,
Correo_E	VARCHAR (200)	NOT NULL, 
Fecha_I		DATE			NOT NULL DEFAULT GETDATE(),
CONSTRAINT PK_Socio  PRIMARY KEY (Id_Socio)
)
GO

CREATE TABLE Libro 
(
Id_Libro	INT				NOT NULL	IDENTITY (1,1),
Titulo		VARCHAR(100)	NOT NULL,
ISBN		VARCHAR(25)		NOT NULL	UNIQUE,
Anio_P		INT			NOT NULL,
Id_Categoria	INT			NOT NULL,
CONSTRAINT PK_Libro PRIMARY KEY(Id_Libro)
)
GO 

CREATE TABLE Categoria
(
Id_Categoria	INT			NOT NULL	IDENTITY(1,1),
Tipo			VARCHAR(25) NOT NULL,
CONSTRAINT PK_Categoria PRIMARY KEY (Id_Categoria)
)
GO

CREATE TABLE Autores
(
Id_Autores		INT			NOT NULL	IDENTITY(1,1),
Nombres			VARCHAR(50)	NOT NULL,
Apellidos		VARCHAR(100)NOT NULL,
Nacionalidad	VARCHAR(50) NOT NULL,
CONSTRAINT PK_Autores PRIMARY KEY (Id_Autores)
)
GO 

CREATE TABLE Prestamo
(
Id_Prestamo		INT			NOT NULL	IDENTITY(1,1),
Fecha_S			DATE		NOT NULL,
Fecha_L			DATE		NOT NULL,
Estado			VARCHAR(15) NOT NULL	CHECK(ESTADO = 'ACTIVO' or ESTADO ='DEVUELTO' or ESTADO = 'CON RETRASO'  ),
Id_Socio		INT			NOT NULL	,
CONSTRAINT PK_Prestamo	PRIMARY KEY (Id_Prestamo)
)
GO

CREATE TABLE Libro_Autores
(
Id_L_A			INT			NOT NULL	IDENTITY(1,1),
Id_Libro		INT			NOT NULL	,
Id_Autores		INT			NOT NULL	,
CONSTRAINT PF_Libro_Autores PRIMARY KEY (Id_L_A)
)
GO


CREATE TABLE Libro_Prestado
(
Id_L_P			INT			NOT NULL	IDENTITY(1,1),
Fecha_D			DATE		NULL,
Id_Prestamo		INT			NOT NULL,
Id_Libro		INT			NOT NULL,
CONSTRAINT PK_Libro_Prestado PRIMARY KEY (Id_L_P),
CONSTRAINT UQ_Prestamo_Libro UNIQUE (Id_Prestamo, Id_Libro)
)
GO



GO
---ACA AGREGAMOS LOS FOREING KEY 
ALTER TABLE Libro
ADD CONSTRAINT FK_Libro_Categoria FOREIGN KEY (Id_Categoria) REFERENCES Categoria(Id_Categoria);
GO

ALTER TABLE Libro_Autores
ADD CONSTRAINT FK_Libro_Autores_Libro FOREIGN KEY (Id_Libro) REFERENCES Libro(Id_Libro),
CONSTRAINT FK_Libro_Autores_Autores FOREIGN KEY (Id_Autores) REFERENCES Autores(Id_Autores);
GO

ALTER TABLE Prestamo 
ADD CONSTRAINT FK_Prestamo_Socio FOREIGN KEY (Id_Socio) REFERENCES Socio(Id_Socio);
GO

ALTER TABLE Libro_Prestado
ADD CONSTRAINT FK_Libro_Prestado_Prestamo FOREIGN KEY (Id_Prestamo) REFERENCES Prestamo(Id_Prestamo),
CONSTRAINT FK_Libro_Prestado_Libro FOREIGN KEY (Id_Libro) REFERENCES Libro(Id_Libro);
GO




