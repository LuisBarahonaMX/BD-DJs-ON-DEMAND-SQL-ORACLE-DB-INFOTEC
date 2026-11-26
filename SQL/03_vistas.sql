
  CREATE OR REPLACE FORCE EDITIONABLE VIEW "DJS_ON_DEMAND"."VW_DJS_EVENTOS" ("ID_EVENTO", "EVENTO", "FECHA", "CIUDAD", "ID_SOCIO", "NOMBRE_ARTISTICO", "ESPECIALIDAD_MUSICAL", "ESTATUS") AS
  SELECT
    e.id_evento,
    e.nombre AS evento,
    e.fecha,
    e.ciudad,
    d.id_socio,
    d.nombre_artistico,
    d.especialidad_musical,
    a.estatus
FROM EVENTO e
JOIN ASIGNACION_SOCIO a
    ON e.id_evento = a.id_evento
JOIN DJ d
    ON a.id_socio = d.id_socio;


  CREATE OR REPLACE FORCE EDITIONABLE VIEW "DJS_ON_DEMAND"."VW_EVENTOS_CLIENTES" ("ID_EVENTO", "EVENTO", "FECHA", "CIUDAD", "NUMERO_CLIENTE", "CLIENTE", "TEMA", "CODIGO_PAQUETE", "COSTO") AS
  SELECT
    e.id_evento,
    e.nombre AS evento,
    e.fecha,
    e.ciudad,
    c.numero_cliente,
    c.nombre || ' ' || c.apellidos AS cliente,
    t.descripcion AS tema,
    p.codigo_paquete,
    e.costo
FROM EVENTO e
JOIN CLIENTE c ON e.numero_cliente = c.numero_cliente
JOIN TEMA t ON e.codigo_tema = t.codigo_tema
JOIN PAQUETE p ON e.codigo_paquete = p.codigo_paquete;


  CREATE OR REPLACE FORCE EDITIONABLE VIEW "DJS_ON_DEMAND"."VW_INGRESOS_CIUDAD" ("CIUDAD", "TOTAL_EVENTOS", "TOTAL_CONTRATADO", "PROMEDIO_EVENTO") AS
  SELECT
    ciudad,
    COUNT(*) AS total_eventos,
    SUM(costo) AS total_contratado,
    ROUND(AVG(costo), 2) AS promedio_evento
FROM EVENTO
GROUP BY ciudad;

