
  CREATE OR REPLACE EDITIONABLE TRIGGER "DJS_ON_DEMAND"."TRG_EVENTO_VALIDAR_COSTO"
BEFORE INSERT OR UPDATE OF costo, codigo_paquete
ON EVENTO
FOR EACH ROW
DECLARE
    v_minimo PAQUETE.costo_minimo%TYPE;
    v_maximo PAQUETE.costo_maximo%TYPE;
BEGIN
    SELECT costo_minimo, costo_maximo
    INTO v_minimo, v_maximo
    FROM PAQUETE
    WHERE codigo_paquete = :NEW.codigo_paquete;

    IF :NEW.costo < v_minimo
       OR :NEW.costo > v_maximo THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'EL COSTO DEL EVENTO ESTA FUERA DEL RANGO DEL PAQUETE'
        );
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'EL PAQUETE SELECCIONADO NO EXISTE'
        );
END;
/
ALTER TRIGGER "DJS_ON_DEMAND"."TRG_EVENTO_VALIDAR_COSTO" ENABLE;


  CREATE OR REPLACE EDITIONABLE TRIGGER "DJS_ON_DEMAND"."TRG_PAQUETE_VALIDAR_RANGO"
BEFORE UPDATE OF costo_minimo, costo_maximo
ON PAQUETE
FOR EACH ROW
DECLARE
    v_conflictos NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_conflictos
    FROM EVENTO
    WHERE codigo_paquete = :NEW.codigo_paquete
      AND (costo < :NEW.costo_minimo
           OR costo > :NEW.costo_maximo);

    IF v_conflictos > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'EL NUEVO RANGO DEJA EVENTOS FUERA DEL PAQUETE'
        );
    END IF;
END;
/
ALTER TRIGGER "DJS_ON_DEMAND"."TRG_PAQUETE_VALIDAR_RANGO" ENABLE;


  CREATE OR REPLACE EDITIONABLE TRIGGER "DJS_ON_DEMAND"."TRG_SOCIO_VALIDAR_SUPERVISOR"
BEFORE INSERT OR UPDATE OF id_gerente
ON SOCIO
FOR EACH ROW
DECLARE
    v_total_gerentes NUMBER;
BEGIN
    IF :NEW.id_gerente IS NULL THEN
        SELECT COUNT(*)
        INTO v_total_gerentes
        FROM GERENTE
        WHERE id_socio = :NEW.id_socio;

        IF v_total_gerentes = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'EL SOCIO DEBE TENER UN GERENTE SUPERVISOR'
            );
        END IF;
    END IF;
END;
/
ALTER TRIGGER "DJS_ON_DEMAND"."TRG_SOCIO_VALIDAR_SUPERVISOR" ENABLE;

