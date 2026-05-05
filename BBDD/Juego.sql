DROP DATABASE IF EXISTS Juego;

CREATE DATABASE Juego;

USE Juego;

CREATE TABLE USUARIOS
     (
      Cuenta VARCHAR (25) NOT NULL PRIMARY KEY,  
      Contrasena VARCHAR (20) NOT NULL , 
      Nombre VARCHAR (25) NOT NULL ,
      Pais VARCHAR (15) NOT NULL , 
      f_nacimiento DATE NOT NULL ,
      f_ingreso TIMESTAMP DEFAULT CURRENT_TIMESTAMP ,
      Mail VARCHAR (25) NOT NULL ,
      Credito SMALLINT NOT NULL ,
      Usuarios_ID_Jue VARCHAR (15) NOT NULL ,
      Usuarios_ID_Part VARCHAR (15) NOT NULL 
     );

CREATE TABLE JUEGOS
     (
      ID_Jue VARCHAR (15) NOT NULL PRIMARY KEY,  
      Nombre VARCHAR (15) NOT NULL
     );

ALTER TABLE USUARIOS ADD CONSTRAINT Usuarios_ID_Jue_FK FOREIGN KEY
    (
     Usuarios_ID_Jue
    )
    REFERENCES JUEGOS
    (
     ID_Jue
    )
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION;

CREATE TABLE OBJETOS
     (
      ID_Obj VARCHAR (15) NOT NULL PRIMARY KEY,  
      Nombre VARCHAR (15) NOT NULL ,
      Categoria VARCHAR (15) NOT NULL ,
      Objetos_ID_Jue VARCHAR (15) NOT NULL ,
      Objetos_ID_Part VARCHAR (15) NOT NULL
     );

ALTER TABLE OBJETOS ADD CONSTRAINT Objetos_ID_Jue_FK FOREIGN KEY
    (
     Objetos_ID_Jue
    )
    REFERENCES JUEGOS
    (
     ID_Jue
    )
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION;

CREATE TABLE PARTIDAS
     (
      ID_Part VARCHAR (15) NOT NULL PRIMARY KEY,  
      Nombre VARCHAR (25) NOT NULL ,
      Estado VARCHAR (1) NOT NULL ,
      Partidas_ID_Jue VARCHAR (15) NOT NULL ,
      Fecha_inicio DATE , 
      Hora_inicio TIMESTAMP
     );

ALTER TABLE PARTIDAS ADD CONSTRAINT Partidas_ID_Jue_FK FOREIGN KEY
    (
     Partidas_ID_Jue
    )
    REFERENCES JUEGOS
    (
     ID_Jue
    )
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION;

ALTER TABLE USUARIOS ADD CONSTRAINT Usuarios_ID_Part_FK FOREIGN KEY
    (
     Usuarios_ID_Part
    )
    REFERENCES PARTIDAS
    (
     ID_Part
    )
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION;

ALTER TABLE OBJETOS ADD CONSTRAINT Objetos_ID_Part_FK FOREIGN KEY
    (
     Objetos_ID_Part
    )
    REFERENCES PARTIDAS
    (
     ID_Part
    )
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION;
    