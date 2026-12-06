USE TecnoShop
GO

CREATE TABLE Cliente
(
Id_Cliente				INT				NOT NULL	IDENTITY(1,1),
Correo					VARCHAR(150)	NOT NULL	UNIQUE,
Nombres					VARCHAR(50)		NOT NULL,
Apellidos				VARCHAR(75)		NOT NULL,
Telefono				VARCHAR(25)		NOT NULL,
Fecha_Registro			DATE			NOT NULL,
CONSTRAINT	PK_Cliente	PRIMARY KEY (Id_Cliente)
)
GO

CREATE TABLE Direcciones 
(
Id_Direccion			INT				NOT NULL	IDENTITY(1,1),
Calle					VARCHAR(50)		NOT NULL,
Distrito				VARCHAR(50)		NOT NULL,
Referencia				VARCHAR(150)	NOT NULL,
Id_Cliente				INT				NOT NULL,
CONSTRAINT	PK_Direcciones PRIMARY KEY (Id_Direccion)
)
GO

CREATE TABLE Producto
(
Id_Producto				INT				NOT NULL	IDENTITY(1,1),
Nombre					VARCHAR(50)		NOT NULL,
Descripcion				VARCHAR(250)	NOT NULL,
Precio_Actual			DECIMAL(8,2)	NOT NULL,
Stock					INT				NOT NULL	CHECK(STOCK>=0),
Id_Categoria			INT				NOT NULL,
Id_Marca				INT				NOT NULL,
CONSTRAINT	PK_Producto	PRIMARY KEY (Id_Producto)
)
GO

CREATE TABLE Categoria 
(
Id_Categoria			INT				NOT NULL	IDENTITY(1,1),
Tipo					VARCHAR(50),
CONSTRAINT PK_Categoria		PRIMARY KEY	(Id_Categoria)
)
GO

CREATE TABLE Marca
(
Id_Marca				INT				NOT NULL	IDENTITY(1,1),
Nombre					VARCHAR(50)		NOT NULL,
CONSTRAINT PK_Marca			PRIMARY KEY	(Id_Marca)
)
GO

CREATE TABLE Pedido
(
Id_Pedido				INT				NOT NULL	IDENTITY(1,1),
Fecha					DATE			NOT NULL,
Metodo_Pago				VARCHAR(50)		NOT NULL	CHECK(Metodo_Pago = 'Tarjeta' or Metodo_Pago = 'YAPE' or Metodo_Pago = 'Contra Entrega' ),
Estado					VARCHAR(50)		NOT NULL	CHECK(Estado = 'Pendiente' or Estado = 'Enviado' or Estado = 'Entregado'),
Id_Cliente				INT				NOT NULL,
Id_Direccion			INT				NOT NULL,
CONSTRAINT PK_Pedido		PRIMARY KEY (Id_Pedido)
)
GO

CREATE TABLE Pedido_Productos
(
Id_Pedido_Productos		INT				NOT NULL	IDENTITY(1,1),
Cantidad				INT				NOT NULL	CHECK(Cantidad >=0),	
Precio					DECIMAL(8,2)	NOT NULL,
Id_Producto			INT				NOT NULL,
Id_Pedido				INT				NOT NULL,
CONSTRAINT	PK_Pedido_Productos	PRIMARY KEY (Id_Pedido_Productos)
)
GO

ALTER TABLE Direcciones
ADD CONSTRAINT FK_Direcciones_Cliente FOREIGN KEY	(Id_Cliente)	REFERENCES	Cliente(Id_Cliente);
GO

ALTER TABLE Producto 
ADD CONSTRAINT FK_Producto_Categoria FOREIGN KEY	(Id_Categoria)	REFERENCES	Categoria(Id_Categoria),
CONSTRAINT FK_Producto_Marca FOREIGN KEY	(Id_Marca)	REFERENCES	Marca(Id_Marca);
GO

ALTER TABLE Pedido 
ADD CONSTRAINT FK_Pedido_Cliente FOREIGN KEY	(Id_Cliente)	REFERENCES	Cliente(Id_Cliente),
CONSTRAINT FK_Pedido_Direccion FOREIGN KEY	(Id_Direccion)	REFERENCES	Direcciones(Id_Direccion);
GO

ALTER TABLE Pedido_Productos 
ADD CONSTRAINT FK_Pedido_Productos_Producto FOREIGN KEY	(Id_Producto)	REFERENCES	Producto(Id_Producto),
CONSTRAINT FK_Pedido_Productos_Pedido FOREIGN KEY	(Id_Pedido)	REFERENCES	Pedido(Id_Pedido);
GO
