USE HotelMirador
GO


CREATE TABLE Habitacion 
(
Id_Habitacion				INT			NOT NULL		IDENTITY(1,1),
Nr_Unico					INT			NOT NULL		UNIQUE,
Id_Tipo						INT			NOT NULL,
Piso						INT			NOT NULL,
Estado						VARCHAR(25)	NOT NULL		CHECK(Estado IN ('Disponible','Mantenimiento') )
CONSTRAINT	PK_Habitacion	PRIMARY KEY	(Id_Habitacion)
)
GO

CREATE TABLE Tipo
(
Id_Tipo						INT			NOT NULL		IDENTITY(1,1),
Tipo						VARCHAR(25)	NOT NULL		CHECK(Tipo IN ('Simple','Doble','Suite')),
Precio						Decimal(8,2)NOT NULL		,
Capacidad					INT			NOT NULL		,
CONSTRAINT PK_Tipo			PRIMARY KEY (Id_Tipo)
)
GO


CREATE TABLE Huesped 
(
Id_Huesped					INT			NOT NULL		IDENTITY(1,1),
Dni							VARCHAR(25)			NOT NULL		UNIQUE,
Nombres						VARCHAR(50)	NOT NULL		,
Apellidos					VARCHAR(75)	NOT NULL		,
Nacionalidad				VARCHAR(50)	NOT NULL		,
Correo						VARCHAR(150)NOT NULL		,
CONSTRAINT PK_Huesped		PRIMARY KEY(Id_Huesped)
)
GO

CREATE TABLE Reserva
(
Id_Reserva					INT			NOT NULL		IDENTITY(1,1),
Fecha_E						DATE		NOT NULL,
Fecha_S						DATE		NOT NULL,
Nr_Personas					INT			NOT NULL,
Estado						VARCHAR(25)	NOT NULL		CHECK(Estado IN ('Reservado','En Estadia','Finalizada','Cancelada')),
Id_Habitacion				INT			NOT NULL,
Id_Huesped					INT			NOT NULL,
CONSTRAINT CK_Reserva_Fechas		CHECK(Fecha_S > Fecha_E),
CONSTRAINT PK_Reserva		PRIMARY KEY (Id_Reserva)
)
GO

CREATE TABLE Catalogo_Servicio
(
    Id_Servicio				INT				NOT NULL	IDENTITY(1,1),
    Nombre_Servicio			VARCHAR(50)		NOT NULL,
    CONSTRAINT PK_Catalogo PRIMARY KEY (Id_Servicio)
)
GO

-- 2. El registro de lo que consumió el huésped en su estadía
CREATE TABLE Consumo_Servicio
(
    Id_Consumo				INT				NOT NULL	IDENTITY(1,1),
    Fecha					DATE			NOT NULL,
    Cantidad				INT				NOT NULL	CHECK (Cantidad > 0),
    Precio_Cobrado			DECIMAL(8,2)	NOT NULL,
    Id_Reserva				INT				NOT NULL, -- Conectado a la reserva
    Id_Servicio				INT				NOT NULL, -- Conectado al catálogo
    CONSTRAINT PK_Consumo PRIMARY KEY (Id_Consumo)
)
GO

ALTER TABLE Habitacion
ADD CONSTRAINT FK_Habitacion_Tipo	FOREIGN	KEY	(Id_Tipo)	REFERENCES	Tipo(Id_Tipo);
GO
ALTER TABLE Reserva
ADD CONSTRAINT FK_Reserva_Huesped	FOREIGN	KEY	(Id_Huesped)	REFERENCES	Huesped(Id_Huesped),
CONSTRAINT FK_Reserva_Habitacion	FOREIGN	KEY	(Id_Habitacion)	REFERENCES	Habitacion(Id_Habitacion);
GO
ALTER TABLE Consumo_Servicio
ADD CONSTRAINT FK_Consumo_Reserva FOREIGN KEY (Id_Reserva) REFERENCES Reserva(Id_Reserva),
    CONSTRAINT FK_Consumo_Servicio FOREIGN KEY (Id_Servicio) REFERENCES Catalogo_Servicio(Id_Servicio);
GO








