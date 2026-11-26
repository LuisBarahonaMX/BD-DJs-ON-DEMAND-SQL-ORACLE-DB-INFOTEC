-- PROYECTO: DJs on Demand
-- SCHEMA: DJS_ON_DEMAND
-- AUDITORIA: ejecutar solo conectado como DJS_ON_DEMAND
SELECT USER AS usuario_actual FROM dual
SELECT COUNT(*) AS total_tablas FROM user_tables
SELECT COUNT(*) AS total_vistas FROM user_views
SELECT COUNT(*) AS total_triggers FROM user_triggers
SELECT COUNT(*) AS total_eventos FROM EVENTO
SELECT object_name, object_type, status FROM user_objects WHERE status <> 'VALID'
SELECT table_name FROM user_tables ORDER BY table_name
