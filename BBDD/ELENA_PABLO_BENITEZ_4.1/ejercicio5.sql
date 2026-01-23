CREATE TABLE Cliente (
    IdCliente NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    Ap1 VARCHAR2(32),
    Ap2 VARCHAR2(32),
    Telefono NUMBER(9),
    TiempoAlquilerRequerido NUMBER(3),
    Email VARCHAR2(64) UNIQUE
);

CREATE TABLE Oficina (
    IdOficina NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    Direccion VARCHAR2(128),
    Telefono NUMBER(9),
    PresupuestoAnual NUMBER(10,2),
    FechaApertura DATE
);

CREATE TABLE Empleado (
    IdEmpleado NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    Ap1 VARCHAR2(32),
    Ap2 VARCHAR2(32),
    FechaContratacion DATE,
    DNI VARCHAR2(9) UNIQUE NOT NULL,
    IdOficina NUMBER(14),
    CONSTRAINT fk_empleado_oficina FOREIGN KEY (IdOficina) REFERENCES Oficina(IdOficina)
);

CREATE TABLE Vehiculo (
    IdVehiculo NUMBER(14) PRIMARY KEY
    -- Se puede ampliar con atributos como matrícula, color, estado, etc.
);

CREATE TABLE Alquiler (
    IdAlquiler NUMBER(14) PRIMARY KEY,
    FechaPrestamo DATE NOT NULL,
    FechaLimite DATE NOT NULL,
    IdVehiculo NUMBER(14),
    IdCliente NUMBER(14),
    CONSTRAINT fk_alquiler_vehiculo FOREIGN KEY (IdVehiculo) REFERENCES Vehiculo(IdVehiculo),
    CONSTRAINT fk_alquiler_cliente FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente)
);

CREATE TABLE Modelo (
    IdModelo NUMBER(14) PRIMARY KEY,
    NombreModelo VARCHAR2(64) NOT NULL,
    FechaFabricacion DATE,
    LugarFabricacion VARCHAR2(64),
    TipoCombustible VARCHAR2(32),
    PotenciaCV NUMBER(4),
    PrecioBase NUMBER(8,2),
    IdMarca NUMBER(14),
    CONSTRAINT fk_modelo_marca FOREIGN KEY (IdMarca) REFERENCES Marca(IdMarca)
);

CREATE TABLE Marca (
    IdMarca NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    LugarOrigen VARCHAR2(64),
    Historia VARCHAR2(256),
    AnioFundacion NUMBER(4),
    TipoIndustria VARCHAR2(64),
    SitioWeb VARCHAR2(128)
);
