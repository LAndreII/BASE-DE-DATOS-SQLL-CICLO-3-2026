USE	RapidoYA
GO

CREATE TABLE Restaurante
(
Id_Restaurante					INT			NOT NULL		IDENTITY(1,1),
RUC								VARCHAR(25)	NOT NULL		UNIQUE,
Nombre							VARCHAR(50)	NOT NULL		,
Direccion						VARCHAR(100)NOT NULL		,
Tipo_Cocina						VARCHAR(50)	NOT NULL		,
CONSTRAINT PK_Restaurante		PRIMARY KEY (Id_Restaurante)
)
GO


CREATE TABLE Plato
(
Id_Plato						INT			NOT NULL		IDENTITY(1,1),
Nombre							VARCHAR(50)	NOT NULL		,
Precio							DECIMAL(8,2)NOT NULL		,
Id_Restaurante					INT			NOT NULL		,
CONSTRAINT	PK_Plato			PRIMARY KEY (Id_Plato)
)
GO


CREATE TABLE Clientes
(
Id_Cliente						INT			NOT NULL		IDENTITY(1,1),
DNI								VARCHAR(25)	NOT NULL		UNIQUE,
Nombres							VARCHAR(50)	NOT NULL		,
Telefono						VARCHAR(25)	NOT NULL		,
Direccion						VARCHAR(100)NOT NULL		,
CONSTRAINT PK_Clientes			PRIMARY KEY (Id_Cliente)
)
GO

CREATE TABLE Repartidor
(
Id_Repartidor					INT			NOT NULL		IDENTITY(1,1),
DNI								VARCHAR(25)	NOT NULL		UNIQUE,
Nombres							VARCHAR(50)	NOT NULL		,
Telefono						VARCHAR(25)	NOT NULL		,
Placa_Moto						VARCHAR(25)	NOT NULL		UNIQUE,
Calificacion					INT			NOT NULL		CHECK(Calificacion >=1 and Calificacion <=5)
CONSTRAINT PK_Repartidor	PRIMARY KEY	(Id_Repartidor)
)
GO

CREATE TABLE Pedido_Plato
(
Id_P_P							INT			NOT NULL		,
Cantidad						INT			NOT NULL		,
Precio_U						DECIMAL(8,2)NOT NULL		,
Id_Plato						INT			NOT NULL		,
Id_Pedido						INT			NOT NULL		,
CONSTRAINT	PK_Pedido_Plato		PRIMARY KEY (Id_P_P)
)
GO

CREATE TABLE Pedido
(
Id_Pedido						INT			NOT NULL		IDENTITY(1,1),
Fecha							DATE		NOT NULL		,
Hora							DATETIME	NOT NULL		,	
Costo							DECIMAL(8,2)NOT NULL		,
Estado							VARCHAR(25)	NOT NULL		CHECK(Estado IN ('PENDIENTE','EN CAMINO', 'ENTREGADO')),
Id_Repartidor					INT			NULL			,
Id_Cliente						INT			NOT NULL		,
Id_Restaurante					INT			NOT NULL		,
Comentario						VARCHAR(200)NULL,   
Calificacion					INT			NULL			CHECK(Calificacion >= 0 and Calificacion <= 5),
CONSTRAINT PK_Pedido			PRIMARY KEY (Id_Pedido)
)
GO

ALTER TABLE Plato
ADD CONSTRAINT FK_Plato_Restaurante		FOREIGN KEY (Id_Restaurante)	REFERENCES	Restaurante(Id_Restaurante);
GO

ALTER TABLE Pedido
ADD CONSTRAINT FK_Pedido_Repartidor			FOREIGN KEY (Id_Repartidor)		REFERENCES	Repartidor(Id_Repartidor),
CONSTRAINT		FK_Pedido_Cliente			FOREIGN KEY	(Id_Cliente)		REFERENCES	Clientes(Id_Cliente),
CONSTRAINT FK_Pedido_Restaurante			FOREIGN KEY (Id_Restaurante) REFERENCES Restaurante(Id_Restaurante);
GO

ALTER TABLE Pedido_Plato
ADD CONSTRAINT FK_PedidoPlato_Plato			FOREIGN KEY (Id_Plato)			REFERENCES	Plato(Id_Plato),
CONSTRAINT FK_PedidoPlato_Pedido			FOREIGN	KEY	(Id_Pedido)			REFERENCES	Pedido(Id_Pedido);
GO