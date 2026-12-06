USE CineLuz;
GO

CREATE TABLE Sala
(
    Id_Sala						INT				NOT NULL	IDENTITY(1,1),
    Nr_Sala						INT				NOT NULL	UNIQUE,
    Tipo						VARCHAR(25)		NOT NULL	CHECK(Tipo IN ('3D','2D','PREMIUM')), -- Corregido PREMIUM con M
    CONSTRAINT PK_Sala PRIMARY KEY (Id_Sala)
)
GO

CREATE TABLE Asiento
(
    Id_Asiento					INT				NOT NULL	IDENTITY(1,1),
    Fila						VARCHAR(5)		NOT NULL,   -- Cambiado a VARCHAR (ej. 'A', 'AA')
    Nr_Asiento					INT				NOT NULL,
    Id_Sala						INT				NOT NULL,   -- El asiento pertenece a la sala
    CONSTRAINT PK_Asiento PRIMARY KEY (Id_Asiento),
    CONSTRAINT UQ_Asiento_Sala UNIQUE (Id_Sala, Fila, Nr_Asiento) -- Único dentro de esa sala
)
GO

CREATE TABLE Pelicula
(
    Id_Pelicula					INT				NOT NULL	IDENTITY(1,1),
    Titulo						VARCHAR(50)		NOT NULL,
    Duracion					INT				NOT NULL	CHECK (Duracion > 0),
    Clasificacion				VARCHAR(25)		NOT NULL	CHECK(Clasificacion IN ('Todo Publico','+14','+18')),
    -- Se eliminó la columna Genero redundante
    CONSTRAINT PK_Pelicula PRIMARY KEY (Id_Pelicula)
)
GO

CREATE TABLE Genero
(
    Id_Genero					INT				NOT NULL	IDENTITY(1,1),
    Nombre						VARCHAR(50)		NOT NULL	UNIQUE,
    CONSTRAINT PK_Genero PRIMARY KEY (Id_Genero)
)
GO

-- Tabla puente Pelicula - Genero
CREATE TABLE P_G
(
    Id_P_G						INT				NOT NULL	IDENTITY(1,1),
    Id_Pelicula					INT				NOT NULL,
    Id_Genero					INT				NOT NULL,
    CONSTRAINT PK_P_G PRIMARY KEY (Id_P_G)
)
GO

CREATE TABLE Funcion
(
    Id_Funcion					INT				NOT NULL	IDENTITY(1,1),
    Fecha						DATE			NOT NULL,
    Hora						TIME			NOT NULL, -- Cambiado a TIME
    Precio_Entrada				DECIMAL(6,2)	NOT NULL, -- Agregado según el caso
    Id_Pelicula					INT				NOT NULL,
    Id_Sala						INT				NOT NULL,
    CONSTRAINT UQ_FUNCION UNIQUE (Id_Sala, Fecha, Hora),
    CONSTRAINT PK_Funcion PRIMARY KEY (Id_Funcion)
)
GO

CREATE TABLE Cliente
(
    Id_Cliente					INT				NOT NULL	IDENTITY(1,1),
    DNI							VARCHAR(25)		NOT NULL	UNIQUE,
    Nombres						VARCHAR(50)		NOT NULL,
    Correo						VARCHAR(150)	NOT NULL,
    CONSTRAINT PK_Cliente PRIMARY KEY (Id_Cliente)
)
GO

CREATE TABLE Compra
(
    Id_Compra					INT				NOT NULL	IDENTITY(1,1),
    MetodoPago					VARCHAR(25)		NOT NULL	CHECK(MetodoPago IN('Efectivo','Tarjeta')),
    Id_Cliente					INT				NOT NULL, -- Conecta quién está pagando
    CONSTRAINT PK_Compra PRIMARY KEY (Id_Compra)
)
GO

CREATE TABLE Entrada
(
    Id_Entrada					INT				NOT NULL	IDENTITY(1,1),
    Precio_Pagado				DECIMAL(6,2)	NOT NULL,
    Fecha						DATE			NOT NULL,
    Id_Funcion					INT				NOT NULL,
    Id_Asiento					INT				NOT NULL,
    Id_Compra					INT				NOT NULL,
    CONSTRAINT UQ_Entrada_Asiento UNIQUE (Id_Asiento, Id_Funcion), -- Bloqueo correcto por función
    CONSTRAINT PK_Entrada PRIMARY KEY (Id_Entrada)
)
GO

-- ==========================================
-- LLAVES FORÁNEAS (FK)
-- ==========================================

ALTER TABLE Asiento
ADD CONSTRAINT FK_Asiento_Sala FOREIGN KEY (Id_Sala) REFERENCES Sala(Id_Sala);
GO

ALTER TABLE P_G
ADD CONSTRAINT FK_PG_Pelicula FOREIGN KEY (Id_Pelicula) REFERENCES Pelicula(Id_Pelicula),
    CONSTRAINT FK_PG_Genero FOREIGN KEY (Id_Genero) REFERENCES Genero(Id_Genero);
GO

ALTER TABLE Funcion
ADD CONSTRAINT FK_Funcion_Pelicula FOREIGN KEY (Id_Pelicula) REFERENCES Pelicula(Id_Pelicula),
    CONSTRAINT FK_Funcion_Sala FOREIGN KEY (Id_Sala) REFERENCES Sala(Id_Sala);
GO

ALTER TABLE Compra
ADD CONSTRAINT FK_Compra_Cliente FOREIGN KEY (Id_Cliente) REFERENCES Cliente(Id_Cliente);
GO

ALTER TABLE Entrada
ADD CONSTRAINT FK_Entrada_Funcion FOREIGN KEY (Id_Funcion) REFERENCES Funcion(Id_Funcion), -- Corregido de Id_Pelicula a Id_Funcion
    CONSTRAINT FK_Entrada_Asiento FOREIGN KEY (Id_Asiento) REFERENCES Asiento(Id_Asiento),
    CONSTRAINT FK_Entrada_Compra FOREIGN KEY (Id_Compra) REFERENCES Compra(Id_Compra);
GO