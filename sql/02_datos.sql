-- SCRIPT DE DATOS DE PRUEBA

-- 1. DATOS DE CLIENTES
INSERT INTO clientes (nombre, apellido, telefono, email, fecha_registro, activo) VALUES
('María', 'González', '555-1234', 'maria.gonzalez@gmail.com', '2024-01-15', true),
('Juan', 'Pérez', '555-2345', 'juan.perez@hotmail.com', '2024-01-20', true),
('Ana', 'Martínez', '555-3456', 'ana.martinez@yahoo.com', '2024-02-01', true),
('Carlos', 'López', '555-4567', 'carlos.lopez@gmail.com', '2024-02-10', true),
('Laura', 'Fernández', '555-5678', 'laura.fernandez@gmail.com', '2024-03-01', true),
('Pedro', 'Sánchez', '555-6789', 'pedro.sanchez@hotmail.com', '2024-03-15', true),
('Sofía', 'Ramírez', '555-7890', 'sofia.ramirez@yahoo.com', '2024-04-01', true),
('Miguel', 'Torres', '555-8901', 'miguel.torres@gmail.com', '2024-04-15', true),
('Elena', 'Díaz', '555-9012', 'elena.diaz@hotmail.com', '2024-05-01', true),
('Roberto', 'García', '555-0123', 'roberto.garcia@gmail.com', '2024-05-15', false); -- Este cliente está inactivo

-- 2. DATOS DE SERVICIOS
INSERT INTO servicios (nombre, descripcion, duracion_minutos, precio, activo) VALUES
('Consulta General', 'Consulta médica general', 30, 50.00, true),
('Consulta Especializada', 'Consulta con especialista', 45, 80.00, true),
('Corte de Cabello', 'Corte y peinado básico', 30, 25.00, true),
('Tinte de Cabello', 'Tinte y tratamiento capilar', 60, 45.00, true),
('Limpieza Dental', 'Limpieza dental profesional', 45, 60.00, true),
('Blanqueamiento Dental', 'Blanqueamiento dental estético', 60, 120.00, true);

-- 3. DATOS DE EMPLEADOS
INSERT INTO empleados (nombre, apellido, especialidad, telefono, email, activo, fecha_contratacion) VALUES
('Dr. José', 'Rodríguez', 'Médico General', '555-1111', 'jose.rodriguez@clinica.com', true, '2023-06-01'),
('Dra. Carmen', 'Morales', 'Dermatóloga', '555-2222', 'carmen.morales@clinica.com', true, '2023-07-15'),
('Laura', 'Vargas', 'Estilista', '555-3333', 'laura.vargas@salon.com', true, '2023-08-01'),
('Carlos', 'Mendoza', 'Barbero', '555-4444', 'carlos.mendoza@salon.com', true, '2023-09-15'),
('Dra. Patricia', 'Reyes', 'Odontóloga', '555-5555', 'patricia.reyes@clinica.com', true, '2023-10-01'),
('Dr. Luis', 'Hernández', 'Médico General', '555-6666', 'luis.hernandez@clinica.com', false, '2023-11-01'); -- Empleado inactivo

-- 4. DATOS DE CITAS
INSERT INTO citas (id_cliente, id_servicio, id_empleado, fecha_hora, duracion_minutos, estado, notas) VALUES
-- Citas de clientes con empleados activos
(1, 1, 1, '2024-06-01 09:00:00', 30, 'realizada', 'Paciente llegó puntual'),
(2, 2, 2, '2024-06-01 10:00:00', 45, 'realizada', 'Consulta de seguimiento'),
(3, 3, 3, '2024-06-02 11:00:00', 30, 'realizada', 'Corte de cabello básico'),
(4, 4, 3, '2024-06-02 15:00:00', 60, 'realizada', 'Tinte completo'),
(5, 5, 5, '2024-06-03 09:30:00', 45, 'realizada', 'Limpieza profunda'),
(6, 6, 5, '2024-06-03 11:00:00', 60, 'realizada', 'Primera sesión de blanqueamiento'),
(7, 1, 1, '2024-06-04 14:00:00', 30, 'confirmada', 'Revisión médica'),
(8, 2, 2, '2024-06-04 15:30:00', 45, 'confirmada', 'Consulta dermatológica'),
(9, 3, 4, '2024-06-05 10:00:00', 30, 'confirmada', 'Corte y perfilado'),
(1, 5, 5, '2024-06-05 14:00:00', 45, 'pendiente', 'Limpieza dental programada'),
(2, 6, 5, '2024-06-06 10:30:00', 60, 'pendiente', 'Blanqueamiento - segunda sesión'),
(3, 1, 1, '2024-06-06 16:00:00', 30, 'pendiente', 'Consulta de rutina'),
(4, 3, 4, '2024-06-07 09:00:00', 30, 'pendiente', 'Corte de cabello'),
(5, 4, 3, '2024-06-07 11:30:00', 60, 'pendiente', 'Tinte y tratamiento'),
(6, 2, 2, '2024-06-08 10:00:00', 45, 'pendiente', 'Consulta dermatológica'),
(7, 1, 1, '2024-06-08 15:00:00', 30, 'cancelada', 'Cliente canceló por emergencia'),
(8, 5, 5, '2024-06-09 09:00:00', 45, 'pendiente', 'Limpieza dental'),
(9, 6, 5, '2024-06-09 11:00:00', 60, 'pendiente', 'Blanqueamiento - sesión final'),
(1, 3, 4, '2024-06-10 10:00:00', 30, 'pendiente', 'Corte de cabello'),
(2, 4, 3, '2024-06-10 14:00:00', 60, 'pendiente', 'Tinte completo');

-- VERIFICACIÓN DE DATOS INSERTADOS
SELECT 'CLIENTES' as Tabla, COUNT(*) as Total FROM clientes
UNION ALL
SELECT 'SERVICIOS', COUNT(*) FROM servicios
UNION ALL
SELECT 'EMPLEADOS', COUNT(*) FROM empleados
UNION ALL
SELECT 'CITAS', COUNT(*) FROM citas;

