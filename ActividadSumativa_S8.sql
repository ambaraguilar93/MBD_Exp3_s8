-- DROP de todas las tablas
DROP TABLE EMPLEADO CASCADE CONSTRAINTS;
DROP TABLE ADMINISTRATIVO CASCADE CONSTRAINTS;
DROP TABLE VENDEDOR CASCADE CONSTRAINTS;
DROP TABLE AFP CASCADE CONSTRAINTS;
DROP TABLE SALUD CASCADE CONSTRAINTS;
DROP TABLE PROVEEDOR CASCADE CONSTRAINTS;
DROP TABLE COMUNA CASCADE CONSTRAINTS;
DROP TABLE REGION CASCADE CONSTRAINTS;
DROP TABLE PRODUCTO CASCADE CONSTRAINTS;
DROP TABLE CATEGORIA CASCADE CONSTRAINTS;
DROP TABLE MARCA CASCADE CONSTRAINTS;
DROP TABLE DETALLE_VENTA CASCADE CONSTRAINTS;
DROP TABLE VENTA CASCADE CONSTRAINTS;
DROP TABLE MEDIO_PAGO CASCADE CONSTRAINTS;

DROP SEQUENCE seq_idSalud;
DROP SEQUENCE seq_idEmpleado;

-- Creacion tablas y sus respectivas restricciones de PK (primary keys)

-- Creacion tabla Empleado
CREATE TABLE empleado 
    ( 
     id_empleado        NUMBER (4)  NOT NULL , 
     rut_empleado       VARCHAR2 (10)  NOT NULL , 
     nombre_empleado    VARCHAR2 (25)  NOT NULL , 
     apellido_paterno   VARCHAR2 (25)  NOT NULL , 
     apellido_materno   VARCHAR2 (25)  NOT NULL , 
     fecha_contratacion DATE  NOT NULL , 
     sueldo_base        NUMBER (10)  NOT NULL , 
     bono_jefatura      NUMBER (10) , 
     activo             CHAR (1)  NOT NULL , 
     tipo_empleado      VARCHAR2 (25)  NOT NULL , 
     cod_empleado       NUMBER (4) , 
     cod_salud          NUMBER (4)  NOT NULL , 
     cod_afp            NUMBER (5)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE empleado 
    ADD CONSTRAINT empleado_pk PRIMARY KEY ( id_empleado ) ;
   
-- Creacion tabla Administrativo 
CREATE TABLE administrativo 
    ( 
     id_empleado NUMBER (4)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE administrativo 
    ADD CONSTRAINT administrativo_pk PRIMARY KEY ( id_empleado ) ;

-- Creacion de tabla Vendedor    
CREATE TABLE vendedor 
    ( 
     id_empleado    NUMBER (4)  NOT NULL , 
     comision_venta NUMBER (5,2)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_pk PRIMARY KEY ( id_empleado ) ;
    
-- Creacion tabla AFP
-- Columna id_afp es un identificador numerico que inicia en 210 e incrementa en 6
CREATE TABLE afp 
    ( 
     id_afp  NUMBER(5) GENERATED ALWAYS AS IDENTITY
     (START WITH 210
      MINVALUE 210
      NOMAXVALUE
      INCREMENT BY 6)
      NOT NULL, 
     nom_afp VARCHAR2 (255)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE afp 
    ADD CONSTRAINT afp_pk PRIMARY KEY ( id_afp ) ;  
  
-- Creacion de tabla Salud  
CREATE TABLE salud 
    ( 
     id_salud  NUMBER (4)  NOT NULL , 
     nom_salud VARCHAR2 (40)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE salud 
    ADD CONSTRAINT salud_pk PRIMARY KEY ( id_salud ) ;    
   
-- Creacion de tabla Proveedor 
CREATE TABLE proveedor 
    ( 
     id_proveedor     NUMBER (5)  NOT NULL , 
     nombre_proveedor VARCHAR2 (150)  NOT NULL , 
     rut_proveedor    VARCHAR2 (10)  NOT NULL , 
     telefono         VARCHAR2 (10)  NOT NULL , 
     email            VARCHAR2 (200)  NOT NULL , 
     direccion        VARCHAR2 (200)  NOT NULL , 
     cod_comuna       NUMBER (4)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_pk PRIMARY KEY ( id_proveedor ) ;
  
-- Creacion tabla Comuna  
CREATE TABLE comuna 
    ( 
     id_comuna  NUMBER (4)  NOT NULL , 
     nom_comuna VARCHAR2 (100)  NOT NULL , 
     cod_region NUMBER (4)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE comuna 
    ADD CONSTRAINT comuna_pk PRIMARY KEY ( id_comuna ) ;    
  
-- Creacion tabla Region  
CREATE TABLE region 
    ( 
     id_region  NUMBER (4)  NOT NULL , 
     nom_region VARCHAR2 (255)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE region 
    ADD CONSTRAINT region_pk PRIMARY KEY ( id_region ) ;    

--Creacion tabla Producto
CREATE TABLE producto 
    ( 
     id_producto     NUMBER (4)  NOT NULL , 
     nombre_producto VARCHAR2 (100)  NOT NULL , 
     precio_unitario NUMBER  NOT NULL , 
     origen_nacional CHAR (1)  NOT NULL , 
     stock_minimo    NUMBER (3)  NOT NULL , 
     activo          CHAR (1)  NOT NULL , 
     cod_marca       NUMBER (3)  NOT NULL , 
     cod_categoria   NUMBER (3)  NOT NULL , 
     cod_proveedor   NUMBER (5)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE producto 
    ADD CONSTRAINT producto_pk PRIMARY KEY ( id_producto ) ;    
  
-- Creacion tabla Categoria  
CREATE TABLE categoria 
    ( 
     id_categoria     NUMBER (3)  NOT NULL , 
     nombre_categoria VARCHAR2 (255)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE categoria 
    ADD CONSTRAINT categoria_pk PRIMARY KEY ( id_categoria ) ;   
   
-- Creacion tabla Marca 
CREATE TABLE marca 
    ( 
     id_marca     NUMBER (3)  NOT NULL , 
     nombre_marca VARCHAR2 (25)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE marca 
    ADD CONSTRAINT marca_pk PRIMARY KEY ( id_marca ) ;    
 
-- Creacion tabla Detalle_venta   
CREATE TABLE detalle_venta 
    ( 
     cod_venta    NUMBER (4)  NOT NULL , 
     cod_producto NUMBER (4)  NOT NULL , 
     cantidad     NUMBER (6)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE detalle_venta 
    ADD CONSTRAINT detalle_venta_pk PRIMARY KEY ( cod_venta, cod_producto ) ;    

-- Creacion tabla Venta  
-- Columna id_venta es un identificador numerico que inicia en 5050 e incrementa en 3
CREATE TABLE venta 
    ( 
     id_venta     NUMBER (4)  GENERATED ALWAYS AS IDENTITY
     (START WITH 5050 INCREMENT BY 3)
     NOT NULL, 
     fecha_venta  DATE  NOT NULL , 
     total_venta  NUMBER (10)  NOT NULL , 
     cod_mpago    NUMBER (3)  NOT NULL , 
     cod_empleado NUMBER (4)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE venta 
    ADD CONSTRAINT venta_pk PRIMARY KEY ( id_venta ) ;    

-- Creacion tabla Medio_pago
CREATE TABLE medio_pago 
    ( 
     id_mpago     NUMBER (3)  NOT NULL , 
     nombre_mpago VARCHAR2 (50)  NOT NULL 
    ) 
;

-- Restriccion de PK
ALTER TABLE medio_pago 
    ADD CONSTRAINT medio_pago_pk PRIMARY KEY ( id_mpago ) ;    
    
-- Restricciones clave foranea (FK)   
ALTER TABLE administrativo 
    ADD CONSTRAINT admin_fk_empleado FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;   
 
ALTER TABLE comuna 
    ADD CONSTRAINT comuna_fk_region FOREIGN KEY 
    ( 
     cod_region
    ) 
    REFERENCES region 
    ( 
     id_region
    ) 
;   
    
ALTER TABLE detalle_venta 
    ADD CONSTRAINT det_venta_fk_producto FOREIGN KEY 
    ( 
     cod_producto
    ) 
    REFERENCES producto 
    ( 
     id_producto
    ) 
;

ALTER TABLE detalle_venta 
    ADD CONSTRAINT det_venta_fk_venta FOREIGN KEY 
    ( 
     cod_venta
    ) 
    REFERENCES venta 
    ( 
     id_venta
    ) 
;

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_afp FOREIGN KEY 
    ( 
     cod_afp
    ) 
    REFERENCES afp 
    ( 
     id_afp
    ) 
;

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_empleado FOREIGN KEY 
    ( 
     cod_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_salud FOREIGN KEY 
    ( 
     cod_salud
    ) 
    REFERENCES salud 
    ( 
     id_salud
    ) 
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_categoria FOREIGN KEY 
    ( 
     cod_categoria
    ) 
    REFERENCES categoria 
    ( 
     id_categoria
    ) 
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_marca FOREIGN KEY 
    ( 
     cod_marca
    ) 
    REFERENCES marca 
    ( 
     id_marca
    ) 
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_proveedor FOREIGN KEY 
    ( 
     cod_proveedor
    ) 
    REFERENCES proveedor 
    ( 
     id_proveedor
    ) 
;

ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_fk_comuna FOREIGN KEY 
    ( 
     cod_comuna
    ) 
    REFERENCES comuna 
    ( 
     id_comuna
    ) 
;

ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_fk_empleado FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE venta 
    ADD CONSTRAINT venta_fk_empleado FOREIGN KEY 
    ( 
     cod_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE venta 
    ADD CONSTRAINT venta_fk_medio_pago FOREIGN KEY 
    ( 
     cod_mpago
    ) 
    REFERENCES medio_pago 
    ( 
     id_mpago
    ) 
;    
    
-- MODIFICACIONES DEL MODELO

-- Restriccion CHECK para que columna sueldo_base de tabla Empleado
-- tenga un monto igual o superior a $400.000
ALTER TABLE empleado
ADD CONSTRAINT ck_sueldoBase CHECK (sueldo_base >= 400000);

-- Restriccion CHECK para que columna comision_venta de tabla Vendedor
-- tenga un rango entre 0 y 0.25
ALTER TABLE vendedor
ADD CONSTRAINT ck_RangoComision CHECK (comision_venta BETWEEN 0 AND 0.25);

-- Restriccion CHECK para que columna stock_minimo de tabla Producto
-- tenga un valor de al menos 3 unidades para registrar una venta
ALTER TABLE producto
ADD CONSTRAINT ck_stockMin CHECK (stock_minimo >= 3);
    
-- Restriccion UNIQUE para que columna email de tabla Proveedor
-- tenga un valor unico e irrepetible
ALTER TABLE proveedor
ADD CONSTRAINT un_EmailProv UNIQUE (email);

-- Restriccion UNIQUE para que columna nombre_marca de tabla Marca
-- tenga un valor unico e irrepetible
ALTER TABLE marca
ADD CONSTRAINT un_NombreMarca UNIQUE (nombre_marca);
    
-- Restriccion CHECK para que columna cantidad de tabla DETALLE_VENTA
-- tenga un valor minimo de 1
ALTER TABLE detalle_venta
ADD CONSTRAINT ck_CantidadDetVen CHECK (cantidad > 0);

 
-- POBLAMIENTO DE DATOS DEL MODELO

-- Columna id_salud de la tabla Salud
-- Debe iniciar en 2050 e incrementar en 10

CREATE SEQUENCE seq_idSalud
  START WITH 2050
  MINVALUE 2050
  NOMAXVALUE
  INCREMENT BY 10
  NOCYCLE;
  
-- Columna id_empleado de la tabla Empleado
-- Debe iniciar en 750 e incrementar en 3

CREATE SEQUENCE seq_idEmpleado
  START WITH 750
  MINVALUE 750
  NOMAXVALUE
  INCREMENT BY 3
  NOCYCLE;
  

-- Poblamiento tabla Region

INSERT INTO REGION (id_region, nom_region)
VALUES (1, 'Region Metropolitana');

INSERT INTO REGION (id_region, nom_region)
VALUES (2, 'Valparaiso');

INSERT INTO REGION (id_region, nom_region)
VALUES (3, 'Biobio');

INSERT INTO REGION (id_region, nom_region)
VALUES (4, 'Los Lagos');

-- Poblamiento tabla Medio_pago

INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago)
VALUES (11, 'Efectivo');

INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago)
VALUES (12, 'Tarjeta Debito');

INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago)
VALUES (13, 'Tarjeta Credito');

INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago)
VALUES (14, 'Cheque');

-- Poblamiento tabla AFP

INSERT INTO AFP (nom_afp)
VALUES ('Habitat');

INSERT INTO AFP (nom_afp)
VALUES ('Cuprum');

INSERT INTO AFP (nom_afp)
VALUES ('Provida');

INSERT INTO AFP (nom_afp)
VALUES ('PlanVital');

-- Poblamiento tabla Salud

INSERT INTO SALUD (id_salud, nom_salud)
VALUES (seq_idSalud.NEXTVAL, 'Fonasa');

INSERT INTO SALUD (id_salud, nom_salud)
VALUES (seq_idSalud.NEXTVAL, 'Isapre Colmena');

INSERT INTO SALUD (id_salud, nom_salud)
VALUES (seq_idSalud.NEXTVAL, 'Isapre Banmedica');

INSERT INTO SALUD (id_salud, nom_salud)
VALUES (seq_idSalud.NEXTVAL, 'Isapre Cruz Blanca');

-- Poblamiento tabla Empleado
INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '11111111-1', 'Marcela', 'Gonzalez', 'Perez', TO_DATE('15-03-2022', 'DD-MM-YYYY'), 950000, 80000, 'S', 'Administrativo','', 2050, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '22222222-2', 'Jose', 'Muñoz', 'Ramirez', TO_DATE('10-07-2021', 'DD-MM-YYYY'), 900000, 75000, 'S', 'Administrativo','', 2060, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '33333333-3', 'Veronica', 'Soto', 'Alarcon', TO_DATE('05-01-2020', 'DD-MM-YYYY'), 880000, 70000, 'S', 'Vendedor',750, 2060, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '44444444-4', 'Luis', 'Reyes', 'Fuentes', TO_DATE('01-04-2023', 'DD-MM-YYYY'), 560000, '', 'S', 'Vendedor',750, 2070, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '55555555-5', 'Claudia', 'Fernandez', 'Lagos', TO_DATE('15-04-2023', 'DD-MM-YYYY'), 600000, '', 'S', 'Vendedor',753, 2070, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '66666666-6', 'Carlos', 'Navarro', 'Vega', TO_DATE('01-05-2023', 'DD-MM-YYYY'), 610000, '', 'S', 'Administrativo',753, 2060, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '77777777-7', 'Javiera', 'Pino', 'Rojas', TO_DATE('10-05-2023', 'DD-MM-YYYY'), 650000, '', 'S', 'Administrativo',750, 2050, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '88888888-8', 'Diego', 'Mella', 'Contretas', TO_DATE('12-05-2023', 'DD-MM-YYYY'), 620000, '', 'S', 'Vendedor',750, 2060, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '99999999-9', 'Fernanda', 'Salas', 'Herrera', TO_DATE('18-05-2023', 'DD-MM-YYYY'), 570000, '', 'S', 'Vendedor',753, 2070, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_idEmpleado.NEXTVAL, '10101010-0', 'Tomas', 'Vidal', 'Espinoza', TO_DATE('01-06-2023', 'DD-MM-YYYY'), 530000, '', 'S', 'Vendedor','', 2050, 222);

-- Poblamiento tabla Venta

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (TO_DATE('15-08-2023', 'DD-MM-YYYY'), 225990, 12, 771);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (TO_DATE('23-10-2023', 'DD-MM-YYYY'), 524990, 13, 777);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (TO_DATE('17-02-2023', 'DD-MM-YYYY'), 466990, 11, 759);

-- RECUPERACION DE DATOS

-- INFORME 1

SELECT id_empleado AS "IDENTIFICADOR",
        nombre_empleado || ' ' || apellido_paterno || ' '  || apellido_materno AS "NOMBRE COMPLETO",
        sueldo_base AS "SALARIO",
        bono_jefatura AS "BONIFICACION",
        sueldo_base + bono_jefatura  AS "SALARIO SIMULADO"
FROM EMPLEADO
WHERE bono_jefatura IS NOT NULL
ORDER BY "SALARIO SIMULADO" DESC,
        apellido_paterno DESC;


-- INFORME 2

SELECT nombre_empleado || ' ' || apellido_paterno || ' '  || apellido_materno AS "EMPLEADO",
        sueldo_base AS "SUELDO",
        sueldo_base * 0.08 AS "POSIBLE AUMENTO",
        sueldo_base + (sueldo_base * 0.08) AS "SUELDO SIMULADO"
FROM EMPLEADO
WHERE sueldo_base BETWEEN 550000 AND 800000
ORDER BY sueldo_base ASC;
        
    



































    
    
    