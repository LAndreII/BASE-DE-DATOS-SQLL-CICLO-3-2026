USE AndesAir;
GO

CREATE TABLE Aeropuerto
(
    Id_Aeropuerto					INT				NOT NULL	IDENTITY(1,1),					
    Codigo							CHAR(3)			NOT NULL	UNIQUE,							
    Nombre							VARCHAR(50)		NOT NULL,
    Ciudad							VARCHAR(50)		NOT NULL,
    CONSTRAINT PK_Aeropuerto PRIMARY KEY (Id_Aeropuerto)
)
GO

CREATE TABLE Avion
(
    Id_Avion						INT				NOT NULL	IDENTITY(1,1),
    Matricula						VARCHAR(25)		NOT NULL	UNIQUE,
    Modelo							VARCHAR(50)		NOT NULL,
    Capacidad						INT				NOT NULL,
    -- Se eliminó el Id_Aeropuerto, ¡los aviones no se quedan fijos!
    CONSTRAINT PK_Avion PRIMARY KEY (Id_Avion)
)
GO

CREATE TABLE Asiento
(
    Id_Asiento						INT				NOT NULL	IDENTITY(1,1), -- IDENTITY agregado
    Fila							INT				NOT NULL,
    Letra							CHAR(1)			NOT NULL,
    Clase							VARCHAR(25)		NOT NULL	CHECK(Clase IN ('Economica','Ejecutiva')),
    Id_Avion						INT				NOT NULL,
    CONSTRAINT PK_Asiento PRIMARY KEY (Id_Asiento)
)
GO 

CREATE TABLE Vuelo
(
    Id_Vuelo						INT				NOT NULL	IDENTITY(1,1),
    Id_A_O							INT				NOT NULL, -- Origen
    Id_A_D							INT				NOT NULL, -- Destino
    Fecha_O							DATE			NOT NULL,
    Fecha_D							DATE			NOT NULL,
    Hora_O							TIME			NOT NULL, -- TIME en lugar de DATETIME
    Hora_D							TIME			NOT NULL,
    Id_Avion						INT				NOT NULL,
    CONSTRAINT CK_Vuelo_Distinto CHECK(Id_A_O <> Id_A_D), -- Exige que sean distintos aeropuertos
    CONSTRAINT CK_Vuelo_Fechas CHECK(Fecha_D >= Fecha_O), -- Mayor o IGUAL (pueden llegar el mismo día)
    CONSTRAINT PK_Vuelo PRIMARY KEY (Id_Vuelo)
)
GO

CREATE TABLE Pasajero
(
    Id_Pasajero						INT				NOT NULL	IDENTITY(1,1),
    Nr_Pasaporte					VARCHAR(25)		NOT NULL	UNIQUE, -- Sugerencia: El pasaporte debe ser único
    Nombres							VARCHAR(50)		NOT NULL,
    Apellidos						VARCHAR(75)		NOT NULL,
    Nacionalidad					VARCHAR(50)		NOT NULL,
    Correo							VARCHAR(150)	NOT NULL,
    CONSTRAINT PK_Pasajero PRIMARY KEY (Id_Pasajero)
)
GO

CREATE TABLE Boleto
(
    Id_Boleto						INT				NOT NULL	IDENTITY(1,1),
    Id_Pasajero						INT				NOT NULL,
    Id_Vuelo						INT				NOT NULL,
    Id_Asiento						INT				NOT NULL,
    Precio_Pagado					DECIMAL(8,2)	NOT NULL,
    Fecha_Compra					DATE			NOT NULL,
    CONSTRAINT UQ_Boleto UNIQUE(Id_Asiento, Id_Vuelo), -- Se quitó al pasajero para bloquear el asiento correctamente
    CONSTRAINT PK_Boleto PRIMARY KEY (Id_Boleto)
)
GO

-- ==========================================
-- LLAVES FORÁNEAS (FK)
-- ==========================================

-- (Se eliminó la FK del avión al aeropuerto porque ya no está ahí)

ALTER TABLE Asiento
ADD CONSTRAINT FK_Asiento_Avion FOREIGN KEY (Id_Avion) REFERENCES Avion(Id_Avion);
GO

ALTER TABLE Vuelo
ADD CONSTRAINT FK_Vuelo_Avion FOREIGN KEY (Id_Avion) REFERENCES Avion(Id_Avion),
    -- Así se conectan dos llaves foráneas hacia la misma tabla (Aeropuerto)
    CONSTRAINT FK_Vuelo_Origen FOREIGN KEY (Id_A_O) REFERENCES Aeropuerto(Id_Aeropuerto),
    CONSTRAINT FK_Vuelo_Destino FOREIGN KEY (Id_A_D) REFERENCES Aeropuerto(Id_Aeropuerto);
GO

ALTER TABLE Boleto
ADD CONSTRAINT FK_Boleto_Vuelo FOREIGN KEY (Id_Vuelo) REFERENCES Vuelo(Id_Vuelo),
    CONSTRAINT FK_Boleto_Pasajero FOREIGN KEY (Id_Pasajero) REFERENCES Pasajero(Id_Pasajero),
    CONSTRAINT FK_Boleto_Asiento FOREIGN KEY (Id_Asiento) REFERENCES Asiento(Id_Asiento);
GO