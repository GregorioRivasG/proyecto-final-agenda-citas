-- SCRIPT DE USUARIOS Y PERMISOS

-- 1. Roles para organizar mejor

-- Rol para usuarios que solo consultan
CREATE ROLE rol_consulta;

-- Rol para usuarios que capturan datos
CREATE ROLE rol_captura;

-- 2. CREAR USUARIOS
-- Usuario de consulta (solo lectura)
CREATE USER usuario_consulta WITH PASSWORD 'Consult@2026';

-- Usuario de captura (lectura + escritura)
CREATE USER usuario_captura WITH PASSWORD 'Captur@2026';

-- 3. ASIGNAR ROLES A USUARIOS
GRANT rol_consulta TO usuario_consulta;
GRANT rol_captura TO usuario_captura;

-- 4. PERMISOS PARA ROL DE CONSULTA (SOLO LECTURA)
-- Permiso para leer todas las tablas
GRANT SELECT ON ALL TABLES IN SCHEMA public TO rol_consulta;

-- 5. PERMISOS PARA ROL DE CAPTURA (LECTURA + ESCRITURA)
-- Permisos para leer y escribir en todas las tablas
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO rol_captura;

-- Permisos para usar secuencias (necesario para INSERT con SERIAL)
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO rol_captura;

-- 6. PERMISOS ADICIONALES PARA EL USUARIO CAPTURA
-- Para eliminar citas (casos específicos)
GRANT DELETE ON TABLE citas TO rol_captura;

-- Permiso para modificar estados de citas
GRANT UPDATE ON TABLE citas TO rol_captura;

-- 7. REVOCAR PERMISOS NO NECESARIOS
-- Usuario de consulta NO debe poder modificar nada
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public FROM rol_consulta;

-- Usuario de consulta NO debe usar secuencias
REVOKE USAGE ON ALL SEQUENCES IN SCHEMA public FROM rol_consulta;

-- 8. VERIFICACIÓN DE PERMISOS
-- Ver los roles y usuarios creados
SELECT rolname FROM pg_roles ORDER BY rolname;

-- Ver los permisos del usuario_consulta
SELECT 
    grantee,
    table_name,
    privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('usuario_consulta', 'usuario_captura')
ORDER BY grantee, table_name;
