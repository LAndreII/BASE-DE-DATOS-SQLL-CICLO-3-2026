USE Sabor_Criollo
GO

CREATE TABLE Mesa
(
Id_Mesa					INT			NOT NULL		IDENTITY(1,1),
Capacidad_Comensales	INT			NOT NULL		,
Zona					VARCHAR(25)	NOT NULL		CHECK(Zona IN('Salon','Terraza')),
CONSTRAINT	PK_Mesa		PRIMARY KEY (Id_Mesa)
)
GO

CREATE TABLE Mesero
(
Id_Mesero				INT			NOT NULL		IDENTITY(1,1),
Dni						VARCHAR(9)	NOT NULL		UNIQUE,
Nombres					VARCHAR(50)	NOT NULL,
Apellidos				VARCHAR(85)	NOT NULL,
Telefono				VARCHAR(25)	NOT NULL,
Fecha_C					DATE		NOT NULL,
CONSTRAINT PK_Mesero	PRIMARY KEY (Id_Mesero)
)
GO


CREATE TABLE Plato
(
Id_Plato				INT			NOT NULL		IDENTITY(1,1),
Categoria				VARCHAR(25)	NOT NULL		CHECK(Categoria IN('Entrada','Fondo','Postre','Bebida')),
Nombre					VARCHAR(50)	NOT NULL		,
Descripcion				VARCHAR(150)NOT NULL		,
Precio					DECIMAL(8,2)NOT NULL		,
CONSTRAINT PK_Plato		PRIMARY KEY	(Id_Plato)
)
GO

CREATE TABLE C_M
(
Id_C_M					INT			NOT NULL		IDENTITY(1,1),
Fecha					DATE		NOT NULL		,
Hora_I					DATETIME	NOT NULL		,
Hora_C					DATETIME	NULL			,
Estado					VARCHAR(25)	NOT NULL		CHECK(Estado IN('Abierta','Pagada','Anulada')),
Metodo_P				VARCHAR(50)	NOT NULL		CHECK(Metodo_P IN('Efectivo','Tarjeta','Yape')),
Propina					DECIMAL(4,2)NOT NULL		,
Id_Mesa					INT			NOT NULL		,
Id_Mesero				INT			NOT NULL		,
CONSTRAINT	CK_C_P_Fecha	CHECK (Hora_I < Hora_C),
CONSTRAINT	PK_C_P			PRIMARY KEY(Id_C_M)
)
GO

CREATE TABLE C_D
(
Id_C_D					INT			NOT NULL		IDENTITY(1,1),
Cantidad_P				INT			NOT NULL		,
Precio					DECIMAL(8,2)NOT NULL		,
Nota					VARCHAR(100)NULL			,
Id_C_M					INT			NOT NULL		,
Id_Plato				INT			NOT NULL		,
CONSTRAINT	PK_Comanda	PRIMARY KEY(Id_C_D) 
)
GO

ALTER TABLE C_M
ADD CONSTRAINT FK_C_M_Mesa	FOREIGN KEY (Id_Mesa)	REFERENCES	Mesa(Id_Mesa),
CONSTRAINT		FK_C_M_Mesero	FOREIGN KEY (Id_Mesero)	REFERENCES	Mesero(Id_Mesero);
GO

ALTER TABLE C_D
ADD CONSTRAINT FK_C_D_C_M	FOREIGN KEY (Id_C_M)	REFERENCES	C_M(Id_C_M),
CONSTRAINT		FK_Plato	FOREIGN KEY (Id_Plato)	REFERENCES	Plato(Id_Plato);














