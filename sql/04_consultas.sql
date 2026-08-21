-- =====================================================
-- 04_consultas.sql
-- Consultas utiles para la agenda de citas
-- =====================================================


-- 1. Mostrar todos los clientes
SELECT *
FROM clientes
ORDER BY id;


-- 2. Mostrar todos los servicios disponibles
SELECT *
FROM servicios
WHERE activo = TRUE
ORDER BY nombre;


-- 3. Mostrar todas las citas con informacion completa
SELECT
    c.id AS id_cita,
    cl.nombre || ' ' || cl.apellido AS cliente,
    s.nombre AS servicio,
    e.nombre || ' ' || e.apellido AS empleado,
    c.fecha_hora,
    c.duracion_minutos,
    c.estado,
    c.notas
FROM citas c
INNER JOIN clientes cl
    ON c.id_cliente = cl.id
INNER JOIN servicios s
    ON c.id_servicio = s.id
INNER JOIN empleados e
    ON c.id_empleado = e.id
ORDER BY c.fecha_hora;


-- 4. Mostrar citas pendientes
SELECT
    c.id AS id_cita,
    cl.nombre || ' ' || cl.apellido AS cliente,
    c.fecha_hora,
    c.estado
FROM citas c
INNER JOIN clientes cl
    ON c.id_cliente = cl.id
WHERE c.estado = 'pendiente'
ORDER BY c.fecha_hora;


-- 5. Cantidad de citas por estado
SELECT
    estado,
    COUNT(*) AS total_citas
FROM citas
GROUP BY estado
ORDER BY total_citas DESC;


-- 6. Cantidad de citas asignadas a cada empleado
SELECT
    e.id,
    e.nombre || ' ' || e.apellido AS empleado,
    COUNT(c.id) AS total_citas
FROM empleados e
LEFT JOIN citas c
    ON e.id = c.id_empleado
GROUP BY e.id, e.nombre, e.apellido
ORDER BY total_citas DESC;


-- 7. Servicios mas solicitados
SELECT
    s.nombre AS servicio,
    COUNT(c.id) AS veces_solicitado
FROM servicios s
LEFT JOIN citas c
    ON s.id = c.id_servicio
GROUP BY s.id, s.nombre
ORDER BY veces_solicitado DESC;


-- 8. Ingreso estimado por servicios realizados
SELECT
    s.nombre AS servicio,
    COUNT(c.id) AS citas_realizadas,
    s.precio,
    COUNT(c.id) * s.precio AS ingreso_estimado
FROM servicios s
LEFT JOIN citas c
    ON s.id = c.id_servicio
    AND c.estado = 'realizada'
GROUP BY s.id, s.nombre, s.precio
ORDER BY ingreso_estimado DESC;