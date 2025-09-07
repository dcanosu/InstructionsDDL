CREATE DATABASE Publicaciones;

USE Publicaciones;

-- Tablas independientes

CREATE TABLE TipoAutor(
	IdTipoAutor INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL UNIQUE,
	CONSTRAINT PK_Id_Tipo_Autor PRIMARY KEY(IdTipoAutor)
);

CREATE TABLE Ciudad(
	IdCiudad INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL,
	CONSTRAINT PK_Id_Ciudad PRIMARY KEY(IdCiudad)
);


CREATE TABLE TipoPublicacion(
	IdTipoPublicacion INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL UNIQUE,
	CONSTRAINT PK_Id_Tipo_Publicacion PRIMARY KEY(IdTipoPublicacion)
);

CREATE TABLE Editorial(
	IdEditorial INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL,
	FechaFundacion DATE NOT NULL,
	Correo VARCHAR(80) NOT NULL UNIQUE,
	Telefono VARCHAR(15) NOT NULL,
	CONSTRAINT PK_Id_Editorial PRIMARY KEY(IdEditorial)
);


CREATE TABLE Serie(
	IdSerie INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL,
	Descripcion VARCHAR(100),
	CONSTRAINT PK_Id_Serie PRIMARY KEY(IdSerie)
);


CREATE TABLE Descriptor(
	IdDescriptor INT IDENTITY,
	Descripcion VARCHAR(100) NOT NULL UNIQUE,
	CONSTRAINT PK_Id_Descriptor PRIMARY KEY(IdDescriptor)
);


CREATE TABLE TipoFormato(
	IdFormato INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL UNIQUE,
	CONSTRAINT PK_Id_Formato PRIMARY KEY(IdFormato)
);

-- Tablas principales

CREATE TABLE Autor(
	IdAutor INT IDENTITY,
	Nombre VARCHAR(50) NOT NULL,
	Apellidos VARCHAR(50) NOT NULL,
	FechaNacimiento DATE NOT NULL,
	Correo VARCHAR(50) NOT NULL UNIQUE,
	IdTipoAutor INT,
	CONSTRAINT PK_Id_Autor PRIMARY KEY(IdAutor),
	CONSTRAINT FK_Autor_TipoAutor FOREIGN KEY(IdTipoAutor)
		REFERENCES TipoAutor(IdTipoAutor)
);

CREATE INDEX IX_Autor_IdTipoAutor ON Autor(IdTipoAutor);

CREATE TABLE Volumen(
	IdVolumen INT IDENTITY,
	IdSerie INT,
	Numero INT NOT NULL,
	Año SMALLINT NOT NULL CHECK (Año BETWEEN 1500 AND 2025),
	CONSTRAINT PK_Id_Volumen PRIMARY KEY(IdVolumen),
	CONSTRAINT FK_Volumen_Serie FOREIGN KEY(IdSerie)
		REFERENCES Serie(IdSerie)
);

CREATE INDEX IX_Volumen_IdSerie ON Volumen(IdSerie);


CREATE TABLE Publicacion(
	IdPublicacion INT IDENTITY,
	Titulo VARCHAR(50) NOT NULL,
	FechaPublicacion DATE NOT NULL,
	NumPaginas INT NOT NULL CHECK (NumPaginas >= 0),
	IdTipoPublicacion INT,
	IdEditorial INT,
	IdVolumen INT,
	CONSTRAINT PK_Id_Publicacion PRIMARY KEY(IdPublicacion),
	CONSTRAINT FK_Tipo_Publicacion FOREIGN KEY (IdTipoPublicacion)
		REFERENCES TipoPublicacion(IdTipoPublicacion),
    CONSTRAINT FK_Publicacion_Editorial FOREIGN KEY (IdEditorial) 
    	REFERENCES Editorial(IdEditorial),
    CONSTRAINT FK_Publicacion_Volumen FOREIGN KEY (IdVolumen) 
    	REFERENCES Volumen(IdVolumen)
);

CREATE INDEX IX_Publicacion_Titulo ON Publicacion(Titulo);
CREATE INDEX IX_Publicacion_FechaPublicacion ON Publicacion(FechaPublicacion);
CREATE INDEX IX_Publicacion_IdTipoPublicacion ON Publicacion(IdTipoPublicacion);
CREATE INDEX IX_Publicacion_IdEditorial ON Publicacion(IdEditorial);
CREATE INDEX IX_Publicacion_IdVolumen ON Publicacion(IdVolumen);

-- Tablas intermedias

CREATE TABLE EditorialCiudad(
	IdEditorial INT NOT NULL,
	IdCiudad INT NOT NULL,
	CONSTRAINT PK_EditorialCiudad PRIMARY KEY(IdEditorial, IdCiudad),
	CONSTRAINT FK_EditorialCiudad_Editorial FOREIGN KEY (IdEditorial)
		REFERENCES Editorial(IdEditorial),
	CONSTRAINT FK_EditorialCiudad_Ciudad FOREIGN KEY (IdCiudad) 
        REFERENCES Ciudad(IdCiudad)
);

CREATE INDEX IX_EditorialCiudad_IdEditorial ON EditorialCiudad(IdEditorial);
CREATE INDEX IX_EditorialCiudad_IdCiudad ON EditorialCiudad(IdCiudad);


CREATE TABLE PublicacionAutor(
	IdPublicacion INT NOT NULL,
	IdAutor INT NOT NULL,
	CONSTRAINT PK_PublicacionAutor PRIMARY KEY(IdPublicacion, IdAutor),
	CONSTRAINT FK_PublicacionAutor_Publicacion FOREIGN KEY (IdPublicacion)
		REFERENCES Publicacion(IdPublicacion),
	CONSTRAINT FK_PublicacionAutor_Autor FOREIGN KEY (IdAutor) 
        REFERENCES Autor(IdAutor)
);

CREATE INDEX IX_PublicacionAutor_IdPublicacion ON PublicacionAutor(IdPublicacion);
CREATE INDEX IX_PublicacionAutor_IdAutor ON PublicacionAutor(IdAutor);


CREATE TABLE PublicacionDescriptor(
	IdPublicacion INT NOT NULL,
	IdDescriptor INT NOT NULL,
	CONSTRAINT PK_PublicacionDescriptor PRIMARY KEY(IdPublicacion, IdDescriptor),
	CONSTRAINT FK_PublicacionDescriptor_Publicacion FOREIGN KEY (IdPublicacion)
		REFERENCES Publicacion(IdPublicacion),
	CONSTRAINT FK_PublicacionDescriptor_Descriptor FOREIGN KEY (IdDescriptor) 
        REFERENCES Descriptor(IdDescriptor)
);

CREATE INDEX IX_PublicacionDescriptor_IdPublicacion ON PublicacionDescriptor(IdPublicacion);
CREATE INDEX IX_PublicacionDescriptor_IdDescriptor ON PublicacionDescriptor(IdDescriptor);


CREATE TABLE PublicacionFormato(
	IdPublicacion INT NOT NULL,
	IdFormato INT NOT NULL,
	CONSTRAINT PK_PublicacionFormato PRIMARY KEY(IdPublicacion, IdFormato),
	CONSTRAINT FK_PublicacionFormato_Publicacion FOREIGN KEY (IdPublicacion)
		REFERENCES Publicacion(IdPublicacion),
	CONSTRAINT FK_PublicacionFormato_Formato FOREIGN KEY (IdFormato) 
        REFERENCES TipoFormato(IdFormato)
);

CREATE INDEX IX_PublicacionFormato_IdPublicacion ON PublicacionFormato(IdPublicacion);
CREATE INDEX IX_PublicacionFormato_IdFormato ON PublicacionFormato(IdFormato);




