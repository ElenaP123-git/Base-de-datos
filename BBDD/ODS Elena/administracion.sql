CREATE TABLE Ciudadano (
    IdCiudadano NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    DNI VARCHAR2(9) UNIQUE NOT NULL,
    IdZona NUMBER(14),
    Edad NUMBER(3),
    Ap1 VARCHAR2(32),
    Ap2 VARCHAR2(32),
    CONSTRAINT fk_ciudadano_zona FOREIGN KEY (IdZona) REFERENCES Zona(IdZona)
);

CREATE TABLE Participacion (
    IdParticipacion NUMBER(14) PRIMARY KEY,
    IdCiudadano NUMBER(14),
    CONSTRAINT fk_participacion_ciudadano FOREIGN KEY (IdCiudadano) REFERENCES Ciudadano(IdCiudadano)
);

CREATE TABLE Necesidad_Problema (
    IdNecesidadProblema NUMBER(14) PRIMARY KEY,
    IdCiudadano NUMBER(14),
    CONSTRAINT fk_necesidad_ciudadano FOREIGN KEY (IdCiudadano) REFERENCES Ciudadano(IdCiudadano)
);

CREATE TABLE Incidencia (
    IdIncidencia NUMBER(14) PRIMARY KEY,
    FechaReporte DATE NOT NULL,
    TipoIncidencia VARCHAR2(64),
    UbicacionGPS VARCHAR2(64),
    Estado VARCHAR2(32),
    Gravedad VARCHAR2(32),
    IdCiudadano NUMBER(14),
    CONSTRAINT fk_incidencia_ciudadano FOREIGN KEY (IdCiudadano) REFERENCES Ciudadano(IdCiudadano)
);

CREATE TABLE Legislacion (
    IdNorma NUMBER(14) PRIMARY KEY,
    Titulo VARCHAR2(128) UNIQUE NOT NULL,
    Ambito VARCHAR2(64) NOT NULL,
    Reglas VARCHAR2(256),
    Sancion VARCHAR2(128),
    Motivos VARCHAR2(128),
    FechaAprobacion DATE
);

CREATE TABLE TipoAccion (
    IdTipoAccion NUMBER(14) PRIMARY KEY,
    IdLegislacion NUMBER(14),
    CONSTRAINT fk_tipoaccion_legislacion FOREIGN KEY (IdLegislacion) REFERENCES Legislacion(IdNorma)
);

CREATE TABLE Zona (
    IdZona NUMBER(14) PRIMARY KEY,
    NombreZona VARCHAR2(64) UNIQUE NOT NULL,
    TipoEcosistema VARCHAR2(64) NOT NULL,
    SuperficieHa NUMBER(8,2),
    Geometria VARCHAR2(128),
    IdNormativa NUMBER(14),
    CONSTRAINT fk_zona_normativa FOREIGN KEY (IdNormativa) REFERENCES Legislacion(IdNorma)
);

CREATE TABLE RiesgoAsociado (
    IdRiesgo NUMBER(14) PRIMARY KEY,
    IdZona NUMBER(14),
    CONSTRAINT fk_riesgo_zona FOREIGN KEY (IdZona) REFERENCES Zona(IdZona)
);

CREATE TABLE Proyecto (
    IdProyecto NUMBER(14) PRIMARY KEY,
    NombreProyecto VARCHAR2(128) NOT NULL,
    DepartamentoLider VARCHAR2(64),
    PresupuestoAsignado NUMBER(10,2),
    FechaInicio DATE NOT NULL,
    FechaFin DATE
);

CREATE TABLE MetaODS (
    IdMetaODS NUMBER(14) PRIMARY KEY,
    IdProyecto NUMBER(14),
    CONSTRAINT fk_metaods_proyecto FOREIGN KEY (IdProyecto) REFERENCES Proyecto(IdProyecto)
);

CREATE TABLE FuenteFinanciacion (
    IdFuenteFinanciacion NUMBER(14) PRIMARY KEY,
    IdProyecto NUMBER(14),
    CONSTRAINT fk_fuente_proyecto FOREIGN KEY (IdProyecto) REFERENCES Proyecto(IdProyecto)
);

CREATE TABLE Administracion (
    IdAdministracion NUMBER(14) PRIMARY KEY,
    NombreUnidad VARCHAR2(64) NOT NULL,
    ResponsableJefe VARCHAR2(64),
    Email VARCHAR2(64) UNIQUE,
    Telefono NUMBER(9),
    DireccionFisica VARCHAR2(128)
);

CREATE TABLE Beneficio (
    IdBeneficio NUMBER(14) PRIMARY KEY,
    NombreActor VARCHAR2(64) UNIQUE NOT NULL,
    NombreRazonSocial VARCHAR2(64),
    DNI VARCHAR2(9) UNIQUE,
    PuntuacionODS15 NUMBER(3)
);

CREATE TABLE ContactoEmail (
    IdContactoEmail NUMBER(14) PRIMARY KEY,
    IdBeneficio NUMBER(14),
    CONSTRAINT fk_contacto_beneficio FOREIGN KEY (IdBeneficio) REFERENCES Beneficio(IdBeneficio)
);

CREATE TABLE Personal (
    IdPersonal NUMBER(14) PRIMARY KEY,
    DNI VARCHAR2(9) UNIQUE NOT NULL,
    Nombre VARCHAR2(64) NOT NULL,
    Email VARCHAR2(64) UNIQUE,
    PuntuacionODS15 NUMBER(3),
    Pais VARCHAR2(32),
    LugarDondeAyuda VARCHAR2(64),
    CHECK(Pais IN ('España','Francia','Portugal','Italia','Alemania','Grecia'))
);
