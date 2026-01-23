CREATE TABLE Sede (
    IdSede NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    Telefono NUMBER(9),
    Ubicacion VARCHAR2(128),
    Email VARCHAR2(64) UNIQUE,
    CapacidadAula NUMBER(4),
    CodigoPostal VARCHAR2(10)
);

CREATE TABLE Ciclo_Formativo (
    IdCiclo NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    DuracionHoras NUMBER(5),
    IdSede NUMBER(14),
    Plazas NUMBER(4),
    Demanda VARCHAR2(64),
    CONSTRAINT fk_ciclo_sede FOREIGN KEY (IdSede) REFERENCES Sede(IdSede)
);

CREATE TABLE Ciclo_Sede (
    IdCicloSede NUMBER(14) PRIMARY KEY,
    FechaInicio DATE NOT NULL,
    FechaFin DATE NOT NULL,
    Turno VARCHAR2(16),
    IdCiclo NUMBER(14),
    IdSede NUMBER(14),
    CONSTRAINT fk_cicloSede_ciclo FOREIGN KEY (IdCiclo) REFERENCES Ciclo_Formativo(IdCiclo),
    CONSTRAINT fk_cicloSede_sede FOREIGN KEY (IdSede) REFERENCES Sede(IdSede),
    CONSTRAINT ck_turno CHECK (Turno IN ('Mañana', 'Tarde', 'Noche'))
);

CREATE TABLE Modulo (
    IdModulo NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    Temario VARCHAR2(256),
    Duracion NUMBER(4)
);

CREATE TABLE Modulo_Requisito (
    IdModuloRequisito NUMBER(14) PRIMARY KEY,
    TipoRequisito VARCHAR2(64),
    IdModulo NUMBER(14),
    CONSTRAINT fk_moduloRequisito_modulo FOREIGN KEY (IdModulo) REFERENCES Modulo(IdModulo)
);

CREATE TABLE Docente (
    IdDocente NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    Ap1 VARCHAR2(32),
    Ap2 VARCHAR2(32),
    DNI VARCHAR2(9) UNIQUE NOT NULL,
    Materia VARCHAR2(64),
    AniosDocencia NUMBER(2)
);

CREATE TABLE Imparte (
    IdImparte NUMBER(14) PRIMARY KEY,
    HorasSemanales NUMBER(3),
    GrupoClase VARCHAR2(32),
    FechaAsignacion DATE,
    IdDocente NUMBER(14),
    IdModulo NUMBER(14),
    IdSede NUMBER(14),
    CONSTRAINT fk_imparte_docente FOREIGN KEY (IdDocente) REFERENCES Docente(IdDocente),
    CONSTRAINT fk_imparte_modulo FOREIGN KEY (IdModulo) REFERENCES Modulo(IdModulo),
    CONSTRAINT fk_imparte_sede FOREIGN KEY (IdSede) REFERENCES Sede(IdSede)
);

CREATE TABLE GrupoClase (
    GrupoClase VARCHAR2(32) PRIMARY KEY,
    IdImparte NUMBER(14),
    CONSTRAINT fk_grupoClase_imparte FOREIGN KEY (IdImparte) REFERENCES Imparte(IdImparte)
);

CREATE TABLE Estudiante (
    IdEstudiante NUMBER(14) PRIMARY KEY,
    Nombre VARCHAR2(64) NOT NULL,
    DNI VARCHAR2(9) UNIQUE NOT NULL,
    Telefono NUMBER(9),
    Email VARCHAR2(64) UNIQUE,
    CursoPeticion VARCHAR2(64)
);

CREATE TABLE Matricula (
    IdMatricula NUMBER(14) PRIMARY KEY,
    PeriodoAcademico VARCHAR2(32),
    Asignaturas VARCHAR2(128),
    IdEstudiante NUMBER(14),
    IdCiclo NUMBER(14),
    CONSTRAINT fk_matricula_estudiante FOREIGN KEY (IdEstudiante) REFERENCES Estudiante(IdEstudiante),
    CONSTRAINT fk_matricula_ciclo FOREIGN KEY (IdCiclo) REFERENCES Ciclo_Formativo(IdCiclo)
);
