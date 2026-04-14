--------------------------------------------------------
-- Archivo creado  - sábado-diciembre-06-2025   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Table CATEGORIA
--------------------------------------------------------

  CREATE TABLE "EXAMEN"."CATEGORIA" 
   (	"ID_CATEGORIA" NUMBER GENERATED ALWAYS AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE , 
	"NOMBRE" VARCHAR2(100 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table EMPLEADO
--------------------------------------------------------

  CREATE TABLE "EXAMEN"."EMPLEADO" 
   (	"ID_EMPLEADO" NUMBER GENERATED ALWAYS AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE , 
	"NOMBRE" VARCHAR2(100 BYTE), 
	"APELLIDO" VARCHAR2(100 BYTE), 
	"CORREO" VARCHAR2(100 BYTE), 
	"FECHA_NACIMIENTO" DATE, 
	"CARNET" VARCHAR2(50 BYTE), 
	"ID_TIPOEMPLEADO" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PRODUCTO
--------------------------------------------------------

  CREATE TABLE "EXAMEN"."PRODUCTO" 
   (	"ID_PRODUCTO" NUMBER GENERATED ALWAYS AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE , 
	"NOMBRE" VARCHAR2(100 BYTE), 
	"FECHA_INGRESO" DATE DEFAULT SYSDATE, 
	"ID_CATEGORIA" NUMBER, 
	"ID_EMPLEADO" NUMBER
   ) SEGMENT CREATION DEFERRED 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table TIPOEMPLEADO
--------------------------------------------------------

  CREATE TABLE "EXAMEN"."TIPOEMPLEADO" 
   (	"ID_TIPOEMPLEADO" NUMBER GENERATED ALWAYS AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE , 
	"NOMBRE" VARCHAR2(100 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table USUARIO
--------------------------------------------------------

  CREATE TABLE "EXAMEN"."USUARIO" 
   (	"ID_USUARIO" NUMBER GENERATED ALWAYS AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE , 
	"LOGIN" VARCHAR2(100 BYTE), 
	"PASS" VARCHAR2(200 BYTE), 
	"ESTADO" NUMBER(1,0) DEFAULT 1, 
	"ID_EMPLEADO" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for View VW_EMPLEADOS
--------------------------------------------------------

  CREATE OR REPLACE FORCE NONEDITIONABLE VIEW "EXAMEN"."VW_EMPLEADOS" ("ID", "NOMBRE", "APELLIDO", "EMAIL", "CARNET", "FECHA_NACIMIENTO", "LOGIN", "TIPO_EMPLEADO", "ID_TIPO") AS 
  SELECT 
    a.id_empleado AS ID, 
    a.nombre AS NOMBRE, a.apellido as APELLIDO,
    a.correo AS EMAIL, 
    a.carnet AS CARNET,
    a.fecha_nacimiento AS "FECHA_NACIMIENTO",
    b.Login AS LOGIN,
    obtener_tipo_empleado(a.id_tipoempleado) AS "TIPO_EMPLEADO",a.id_tipoempleado AS "ID_TIPO"
FROM EMPLEADO a
INNER JOIN USUARIO b 
ON a.id_empleado = b.id_empleado
;
REM INSERTING into EXAMEN.CATEGORIA
SET DEFINE OFF;
Insert into EXAMEN.CATEGORIA (ID_CATEGORIA,NOMBRE) values (1,'ELECTRODOMESTICOS');
Insert into EXAMEN.CATEGORIA (ID_CATEGORIA,NOMBRE) values (2,'COMPUTADORAS');
REM INSERTING into EXAMEN.EMPLEADO
SET DEFINE OFF;
Insert into EXAMEN.EMPLEADO (ID_EMPLEADO,NOMBRE,APELLIDO,CORREO,FECHA_NACIMIENTO,CARNET,ID_TIPOEMPLEADO) values (181,'Juana','Pocasangre','juana.pocasangre@hotmail.com',to_date('09/10/90','DD/MM/RR'),'1555',2);
Insert into EXAMEN.EMPLEADO (ID_EMPLEADO,NOMBRE,APELLIDO,CORREO,FECHA_NACIMIENTO,CARNET,ID_TIPOEMPLEADO) values (22,'Diego','Ceron','diego.ceron@hotmail.com',to_date('03/02/25','DD/MM/RR'),'5554',2);
Insert into EXAMEN.EMPLEADO (ID_EMPLEADO,NOMBRE,APELLIDO,CORREO,FECHA_NACIMIENTO,CARNET,ID_TIPOEMPLEADO) values (41,'Karla','Aparicio','karla.aparicio@hotmail.com',to_date('15/06/90','DD/MM/RR'),'3457',1);
Insert into EXAMEN.EMPLEADO (ID_EMPLEADO,NOMBRE,APELLIDO,CORREO,FECHA_NACIMIENTO,CARNET,ID_TIPOEMPLEADO) values (161,'Andrea','Lopez','andrea.lopez@hotmail.com',to_date('11/10/94','DD/MM/RR'),'1568',2);
Insert into EXAMEN.EMPLEADO (ID_EMPLEADO,NOMBRE,APELLIDO,CORREO,FECHA_NACIMIENTO,CARNET,ID_TIPOEMPLEADO) values (201,'Luis','Alvarado','luis.alvarado@hotmail.com',to_date('09/03/97','DD/MM/RR'),'2280',2);
Insert into EXAMEN.EMPLEADO (ID_EMPLEADO,NOMBRE,APELLIDO,CORREO,FECHA_NACIMIENTO,CARNET,ID_TIPOEMPLEADO) values (144,'Alejandro','Rodriguez','alejandro.rodriguez@hotmail.com',to_date('03/11/99','DD/MM/RR'),'4433',1);
REM INSERTING into EXAMEN.PRODUCTO
SET DEFINE OFF;
REM INSERTING into EXAMEN.TIPOEMPLEADO
SET DEFINE OFF;
Insert into EXAMEN.TIPOEMPLEADO (ID_TIPOEMPLEADO,NOMBRE) values (1,'ADMINISTRADOR');
Insert into EXAMEN.TIPOEMPLEADO (ID_TIPOEMPLEADO,NOMBRE) values (2,'NORMAL');
REM INSERTING into EXAMEN.USUARIO
SET DEFINE OFF;
Insert into EXAMEN.USUARIO (ID_USUARIO,LOGIN,PASS,ESTADO,ID_EMPLEADO) values (201,'jp1555','90ED72AF34AD5DEA4E88D6D96897122F0A07B43392DBFDFCB8D1DF28E9FB8FB5',1,181);
Insert into EXAMEN.USUARIO (ID_USUARIO,LOGIN,PASS,ESTADO,ID_EMPLEADO) values (22,'dc5554','66F6BC4431D46FE5FE060D594C8726BF83214A6AD5B47EB5AFF92BD4E7B18E2F',1,22);
Insert into EXAMEN.USUARIO (ID_USUARIO,LOGIN,PASS,ESTADO,ID_EMPLEADO) values (41,'ka3457','E82595C89F3AF10925C9D7F7162BB2C232D6C992978E021782E5ABCCEDB121A6',1,41);
Insert into EXAMEN.USUARIO (ID_USUARIO,LOGIN,PASS,ESTADO,ID_EMPLEADO) values (181,'al1568','BFE93A5B94DA3A4B8F1838894E2669EFAF5A7377C7AA3D42B0DDCFFB1148A125',1,161);
Insert into EXAMEN.USUARIO (ID_USUARIO,LOGIN,PASS,ESTADO,ID_EMPLEADO) values (221,'la2280','86DCE3653F24D97E1034B96CDD0C43C1ECFEF6FEEBAD4A220B50E86429295160',1,201);
Insert into EXAMEN.USUARIO (ID_USUARIO,LOGIN,PASS,ESTADO,ID_EMPLEADO) values (164,'ar4433','F6BE31CF769105EC8629D7C07AB0485C5FEBE8F1B51BE918956B294449A42F03',1,144);
--------------------------------------------------------
--  DDL for Trigger TRG_ACTUALIZAR_LOGIN_USUARIO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "EXAMEN"."TRG_ACTUALIZAR_LOGIN_USUARIO" 
AFTER UPDATE OF nombre, apellido, carnet ON EMPLEADO
FOR EACH ROW
DECLARE
    v_login_nuevo VARCHAR2(100);
BEGIN
    -- Generar el nuevo login: primera letra del nombre + primera del apellido + carnet
    v_login_nuevo := LOWER(SUBSTR(:NEW.nombre, 1, 1) || SUBSTR(:NEW.apellido, 1, 1) || :NEW.carnet);

    -- Actualizar el login en la tabla USUARIO
    UPDATE USUARIO
    SET login = v_login_nuevo
    WHERE id_empleado = :NEW.id_empleado;

END;
/
ALTER TRIGGER "EXAMEN"."TRG_ACTUALIZAR_LOGIN_USUARIO" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_CREAR_USUARIO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "EXAMEN"."TRG_CREAR_USUARIO" 
AFTER INSERT ON EMPLEADO
FOR EACH ROW
DECLARE
    v_login     VARCHAR2(100);
    v_password  VARCHAR2(200);
BEGIN
    -- Crear el login: primera letra del nombre + primera del apellido + carnet (todo en minúsculas)
    v_login := LOWER(SUBSTR(:NEW.nombre, 1, 1) || SUBSTR(:NEW.apellido, 1, 1) || :NEW.carnet);

    -- Crear la contraseña como fecha nacimiento (formato DDMMYYYY) y encriptarla con SHA-256
    v_password := RAWTOHEX(
                    DBMS_CRYPTO.HASH(
                        UTL_I18N.STRING_TO_RAW(TO_CHAR(:NEW.fecha_nacimiento, 'DDMMYYYY'), 'AL32UTF8'),
                        DBMS_CRYPTO.HASH_SH256
                    )
                  );

    -- Insertar el nuevo usuario
    INSERT INTO USUARIO (
        login, pass, estado, id_empleado
    ) VALUES (
        v_login, v_password, 1, :NEW.id_empleado
    );
END;
/
ALTER TRIGGER "EXAMEN"."TRG_CREAR_USUARIO" ENABLE;
--------------------------------------------------------
--  DDL for Procedure SP_EDITAR_EMPLEADO
--------------------------------------------------------
set define off;

  CREATE OR REPLACE NONEDITIONABLE PROCEDURE "EXAMEN"."SP_EDITAR_EMPLEADO" (
	p_id_empleado IN NUMBER,
	p_nombre IN VARCHAR2,
    p_apellido IN VARCHAR2,
    p_correo IN VARCHAR2,
    p_fecha_nacimiento IN DATE,
    p_carnet IN VARCHAR2,
    p_id_tipoempleado IN NUMBER,
    p_resultado OUT NUMBER,  -- 1 = éxito, 0 = error (duplicado o datos nulos)
    p_login OUT VARCHAR2
)
IS 
	v_count INT;
    v_count1 INT;
BEGIN 
	IF p_nombre IS NULL OR p_apellido IS NULL OR p_correo IS NULL OR 
       p_fecha_nacimiento IS NULL OR p_carnet IS NULL OR p_id_tipoempleado IS NULL THEN
       p_resultado := 0;
       p_login := NULL;
       RETURN;
    END IF;

	SELECT COUNT(*) INTO v_count
    FROM EMPLEADO
    WHERE UPPER(TRIM(correo)) = UPPER(TRIM(p_correo)) AND id_empleado != p_id_empleado;
    
    SELECT COUNT(*) INTO v_count1
    FROM EMPLEADO
    WHERE UPPER(TRIM(carnet)) = UPPER(TRIM(p_carnet)) AND id_empleado != p_id_empleado;

	IF v_count > 0 THEN
        p_resultado := -2;  -- No se puede actualizar por correo duplicado
        p_login := NULL;
    ELSIF v_count1 > 0 THEN
        p_resultado := -1;  -- Carnet duplicado
        p_login := NULL;
    ELSE
        -- Actualizar el empleado
        UPDATE EMPLEADO
		SET nombre = p_nombre,
        apellido = p_apellido,
        correo = p_correo,
        fecha_nacimiento = p_fecha_nacimiento,
        carnet = p_carnet,
        id_tipoempleado = p_id_tipoempleado
		WHERE id_empleado = p_id_empleado;

        COMMIT;
		BEGIN
            SELECT login INTO p_login
            FROM USUARIO
            WHERE id_empleado = p_id_empleado;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                p_login := NULL; -- Si no hay login aún para ese empleado
        END;
        p_resultado := 1;  -- Actualización exitosa
    END IF;
END;

/
--------------------------------------------------------
--  DDL for Procedure SP_ELIMINAR_EMPLEADO
--------------------------------------------------------
set define off;

  CREATE OR REPLACE NONEDITIONABLE PROCEDURE "EXAMEN"."SP_ELIMINAR_EMPLEADO" (
    p_idempleado IN NUMBER,
    p_resultado OUT NUMBER
)
IS
    v_count number;
BEGIN
    IF p_idempleado IS NULL THEN
        p_resultado :=0;
        RETURN;
    END IF;

    SELECT COUNT(*) INTO v_count
    FROM EMPLEADO
    WHERE ID_EMPLEADO = p_idempleado;


    IF v_count = 0 THEN
        p_resultado :=0;
        RETURN;
    ELSE
        DELETE FROM EMPLEADO WHERE ID_EMPLEADO = p_idempleado;
        p_resultado :=1;
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        -- Captura cualquier otro error
        p_resultado := -1;
END;

/
--------------------------------------------------------
--  DDL for Procedure SP_INSERTAR_EMPLEADO
--------------------------------------------------------
set define off;

  CREATE OR REPLACE NONEDITIONABLE PROCEDURE "EXAMEN"."SP_INSERTAR_EMPLEADO" (
    p_nombre IN VARCHAR2,
    p_apellido IN VARCHAR2,
    p_correo IN VARCHAR2,
    p_fecha_nacimiento IN DATE,
    p_carnet IN VARCHAR2,
    p_id_tipoempleado IN NUMBER,
    p_resultado OUT NUMBER,  -- 1 = éxito, 0 = error (duplicado o datos nulos)
    p_login OUT VARCHAR2
)
IS
    v_id_empleado EMPLEADO.id_empleado%TYPE;
    v_count INT;
    v_count1 INT;
BEGIN
    -- Validar datos no nulos
    IF p_nombre IS NULL OR p_apellido IS NULL OR p_correo IS NULL OR 
       p_fecha_nacimiento IS NULL OR p_carnet IS NULL OR p_id_tipoempleado IS NULL THEN
       p_resultado := 0;
       p_login := NULL;
       RETURN;
    END IF;

    
    -- Validar si el correo ya existe (ignorando mayúsculas y espacios)
    SELECT COUNT(*) INTO v_count
    FROM EMPLEADO
    WHERE UPPER(TRIM(correo)) = UPPER(TRIM(p_correo));
    
    -- Validar si el carnet ya existe
    SELECT COUNT(*) INTO v_count1
    FROM EMPLEADO
    WHERE UPPER(TRIM(carnet)) = UPPER(TRIM(p_carnet));

    IF v_count > 0 THEN
        p_resultado := -2;  -- Correo duplicado
        p_login := NULL;
        RETURN;
    ELSIF v_count1 > 0 THEN
        p_resultado := -1;  -- Carnet duplicado
        p_login := NULL;
        RETURN;
    ELSE
        -- Insertar empleado y capturar id_empleado autoincremental
        INSERT INTO EMPLEADO (nombre, apellido, correo, fecha_nacimiento, carnet, id_tipoempleado)
        VALUES (p_nombre, p_apellido, p_correo, p_fecha_nacimiento, p_carnet, p_id_tipoempleado)
        RETURNING id_empleado INTO v_id_empleado; --Obtener id empleado insertado

        COMMIT;

        -- Obtener login de usuario asociado al empleado insertado
        BEGIN
            SELECT login INTO p_login
            FROM USUARIO
            WHERE id_empleado = v_id_empleado;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                p_login := NULL; -- Si no hay login aún para ese empleado
        END;

        p_resultado := 1;  -- Inserción exitosa
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        p_resultado := 0;
        p_login := NULL;
        ROLLBACK;
END;

/
--------------------------------------------------------
--  DDL for Procedure SP_VALIDAR_USUARIO
--------------------------------------------------------
set define off;

  CREATE OR REPLACE NONEDITIONABLE PROCEDURE "EXAMEN"."SP_VALIDAR_USUARIO" (
    p_login         IN  VARCHAR2,
    p_password      IN  VARCHAR2,      -- Este debe venir en formato DDMMYYYY (ej: '12031995')
    p_resultado     OUT NUMBER,        -- 1 = login correcto, 0 = incorrecto, -1 = error
    p_id_usuario    OUT NUMBER,        -- ID del usuario si login correcto
    p_login_usuario OUT VARCHAR2,       -- Login real si login correcto
    p_nombre OUT VARCHAR2,
    p_apellido OUT VARCHAR2,
    p_correo OUT VARCHAR2,
    p_fecha_nacimiento OUT DATE,
    p_carnet OUT VARCHAR2,
    p_id_tipoempleado OUT NUMBER
)
IS
    v_password_hash VARCHAR2(200);
BEGIN
    -- Inicializar OUTs
    p_resultado := 0;
    p_id_usuario := NULL;
    p_login_usuario := NULL;
    p_nombre :=NULL;
    p_apellido :=NULL;
    p_correo :=NULL;
    p_fecha_nacimiento :=NULL;
    p_carnet :=NULL;
    p_id_tipoempleado :=0;

    -- Generar hash SHA-256 de la contraseña ingresada (formato DDMMYYYY)
    v_password_hash := RAWTOHEX(
                           DBMS_CRYPTO.HASH(
                               UTL_I18N.STRING_TO_RAW(p_password, 'AL32UTF8'),
                               DBMS_CRYPTO.HASH_SH256
                           )
                       );

    -- Buscar el usuario con login y hash correcto
    BEGIN
        SELECT a.id_usuario, a.login, b.nombre,b.apellido,correo,b.fecha_nacimiento,b.carnet,b.id_tipoempleado
        INTO p_id_usuario, p_login_usuario, p_nombre,p_apellido,p_correo,p_fecha_nacimiento,p_carnet,p_id_tipoempleado
        FROM USUARIO a
        INNER JOIN EMPLEADO B on a.id_empleado = b.id_empleado
        WHERE LOWER(a.login) = LOWER(p_login)
          AND a.pass = v_password_hash;

        -- Coincidencia encontrada
        p_resultado := 1;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            -- Login o contraseña incorrectos
            p_resultado := 0;
        WHEN OTHERS THEN
            -- Error inesperado
            p_resultado := -1;
    END;

EXCEPTION
    WHEN OTHERS THEN
        -- Error general en el procedimiento
        p_resultado := -1;
        p_id_usuario := NULL;
        p_login_usuario := NULL;
END;

/
--------------------------------------------------------
--  DDL for Function OBTENER_TIPO_EMPLEADO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE FUNCTION "EXAMEN"."OBTENER_TIPO_EMPLEADO" (
    p_id_tipoempleado IN NUMBER
) RETURN VARCHAR2
IS
    v_nombre VARCHAR2(100);
BEGIN
    -- Buscar el tipo de empleado
    SELECT nombre INTO v_nombre
    FROM TIPOEMPLEADO
    WHERE id_tipoempleado = p_id_tipoempleado;

    RETURN v_nombre;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;  -- Si no existe el empleado, retorna NULL
END;

/
--------------------------------------------------------
--  Constraints for Table TIPOEMPLEADO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."TIPOEMPLEADO" MODIFY ("ID_TIPOEMPLEADO" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."TIPOEMPLEADO" ADD PRIMARY KEY ("ID_TIPOEMPLEADO")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PRODUCTO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."PRODUCTO" MODIFY ("ID_PRODUCTO" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."PRODUCTO" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."PRODUCTO" ADD PRIMARY KEY ("ID_PRODUCTO")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table CATEGORIA
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."CATEGORIA" MODIFY ("ID_CATEGORIA" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."CATEGORIA" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."CATEGORIA" ADD PRIMARY KEY ("ID_CATEGORIA")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table USUARIO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."USUARIO" MODIFY ("ID_USUARIO" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."USUARIO" MODIFY ("LOGIN" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."USUARIO" MODIFY ("PASS" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."USUARIO" MODIFY ("ESTADO" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."USUARIO" ADD CHECK (estado IN (0, 1)) ENABLE;
  ALTER TABLE "EXAMEN"."USUARIO" ADD PRIMARY KEY ("ID_USUARIO")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "EXAMEN"."USUARIO" ADD UNIQUE ("LOGIN")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table EMPLEADO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."EMPLEADO" MODIFY ("ID_EMPLEADO" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."EMPLEADO" MODIFY ("NOMBRE" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."EMPLEADO" MODIFY ("APELLIDO" NOT NULL ENABLE);
  ALTER TABLE "EXAMEN"."EMPLEADO" ADD PRIMARY KEY ("ID_EMPLEADO")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "EXAMEN"."EMPLEADO" ADD UNIQUE ("CORREO")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "EXAMEN"."EMPLEADO" ADD UNIQUE ("CARNET")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table EMPLEADO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."EMPLEADO" ADD CONSTRAINT "FK_EMPLEADO_TIPOEMPLEADO" FOREIGN KEY ("ID_TIPOEMPLEADO")
	  REFERENCES "EXAMEN"."TIPOEMPLEADO" ("ID_TIPOEMPLEADO") ON DELETE SET NULL ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table PRODUCTO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."PRODUCTO" ADD CONSTRAINT "FK_PRODUCTO_CATEGORIA" FOREIGN KEY ("ID_CATEGORIA")
	  REFERENCES "EXAMEN"."CATEGORIA" ("ID_CATEGORIA") ENABLE;
  ALTER TABLE "EXAMEN"."PRODUCTO" ADD CONSTRAINT "FK_PRODUCTO_EMPLEADO" FOREIGN KEY ("ID_EMPLEADO")
	  REFERENCES "EXAMEN"."EMPLEADO" ("ID_EMPLEADO") ON DELETE CASCADE ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table USUARIO
--------------------------------------------------------

  ALTER TABLE "EXAMEN"."USUARIO" ADD CONSTRAINT "FK_USUARIO_EMPLEADO" FOREIGN KEY ("ID_EMPLEADO")
	  REFERENCES "EXAMEN"."EMPLEADO" ("ID_EMPLEADO") ON DELETE CASCADE ENABLE;
