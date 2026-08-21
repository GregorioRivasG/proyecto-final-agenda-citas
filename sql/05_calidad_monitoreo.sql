-- =====================================================
-- 05_calidad_monitoreo.sql
-- Consultas de calidad y monitoreo
-- Agenda de citas
-- =====================================================


-- =====================================================
-- 1. CALIDAD DE LOS DATOS
-- =====================================================

-- 1.1 Buscar clientes con datos nulos
SELECT *
FROM clientes
WHERE nombre IS NULL
   OR apellido IS NULL
   OR telefono IS NULL
   OR email IS NULL;


-- 1.2 Buscar correos duplicados en clientes
SELECT
    email,
    COUNT(*) AS cantidad
FROM clientes
GROUP BY email
HAVING COUNT(*) > 1;


-- 1.3 Buscar teléfonos vacíos
SELECT *
FROM clientes
WHERE TRIM(telefono) = '';


-- 1.4 Buscar correos con formato posiblemente inválido
SELECT *
FROM clientes
WHERE email NOT LIKE '%@%._%';


-- 1.5 Buscar citas con clientes inexistentes
SELECT c.*
FROM citas c
LEFT JOIN clientes cl
    ON c.id_cliente = cl.id
WHERE cl.id IS NULL;


-- 1.6 Buscar citas con servicios inexistentes
SELECT c.*
FROM citas c
LEFT JOIN servicios s
    ON c.id_servicio = s.id
WHERE s.id IS NULL;


-- 1.7 Buscar citas con empleados inexistentes
SELECT c.*
FROM citas c
LEFT JOIN empleados e
    ON c.id_empleado = e.id
WHERE e.id IS NULL;


-- 1.8 Buscar servicios con precio inválido
SELECT *
FROM servicios
WHERE precio < 0;


-- 1.9 Buscar servicios con duración inválida
SELECT *
FROM servicios
WHERE duracion_minutos <= 0;


-- 1.10 Buscar estados de cita inválidos
SELECT *
FROM citas
WHERE estado NOT IN (
    'pendiente',
    'confirmada',
    'realizada',
    'cancelada'
);


-- 1.11 Buscar posibles citas duplicadas
SELECT
    id_empleado,
    fecha_hora,
    COUNT(*) AS cantidad
FROM citas
GROUP BY id_empleado, fecha_hora
HAVING COUNT(*) > 1;


-- =====================================================
-- 2. MONITOREO DE POSTGRESQL
-- =====================================================

-- 2.1 Nombre de la base de datos actual
SELECT current_database() AS base_actual;


-- 2.2 Tamaño total de la base de datos
SELECT
    pg_size_pretty(
        pg_database_size(current_database())
    ) AS tamano_base_datos;


-- 2.3 Conexiones activas a la base actual
SELECT
    pid,
    datname,
    usename,
    client_addr,
    state
FROM pg_stat_activity
WHERE datname = current_database();


-- 2.4 Cantidad de conexiones actuales
SELECT
    COUNT(*) AS conexiones_actuales
FROM pg_stat_activity
WHERE datname = current_database();


-- 2.5 Tamaño de cada tabla
SELECT
    relname AS tabla,
    pg_size_pretty(
        pg_total_relation_size(relid)
    ) AS tamano
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;


-- 2.6 Cantidad de registros por tabla
SELECT 'clientes' AS tabla, COUNT(*) AS registros
FROM clientes

UNION ALL

SELECT 'servicios', COUNT(*)
FROM servicios

UNION ALL

SELECT 'empleados', COUNT(*)
FROM empleados

UNION ALL

SELECT 'citas', COUNT(*)
FROM citas;


-- =====================================================
-- 3. EXPLAIN
-- =====================================================

-- Analizar cómo PostgreSQL ejecuta una consulta con JOIN

EXPLAIN
SELECT
    c.id AS id_cita,
    cl.nombre || ' ' || cl.apellido AS cliente,
    s.nombre AS servicio,
    e.nombre || ' ' || e.apellido AS empleado,
    c.fecha_hora,
    c.estado
FROM citas c
INNER JOIN clientes cl
    ON c.id_cliente = cl.id
INNER JOIN servicios s
    ON c.id_servicio = s.id
INNER JOIN empleados e
    ON c.id_empleado = e.id
WHERE c.estado = 'pendiente'
ORDER BY c.fecha_hora;