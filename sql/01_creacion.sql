--script para crear las tablas

--borrar tablas para reinciar
DROP TABLE IF EXISTS citas CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS servicios CASCADE;
DROP TABLE IF EXISTS empleados CASCADE;

-- 1. TABLA CLIENTES
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    fecha_registro DATE DEFAULT CURRENT_DATE,
    activo BOOLEAN DEFAULT TRUE,
    --email debe tener formato válido
    CONSTRAINT email_valido CHECK (email LIKE '%@%._%')
);

-- 2. TABLA SERVICIOS
CREATE TABLE servicios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    duracion_minutos INTEGER NOT NULL CHECK (duracion_minutos > 0),
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    activo BOOLEAN DEFAULT TRUE
);

-- 3. TABLA EMPLEADOS
CREATE TABLE empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    activo BOOLEAN DEFAULT TRUE,
    fecha_contratacion DATE DEFAULT CURRENT_DATE
);

-- 4. TABLA CITAS
CREATE TABLE citas (
    id SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_servicio INTEGER NOT NULL,
    id_empleado INTEGER NOT NULL,
    fecha_hora TIMESTAMP NOT NULL,
    duracion_minutos INTEGER DEFAULT 30,
    estado VARCHAR(20) DEFAULT 'pendiente',
    notas TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    --llaves foraneas
    CONSTRAINT fk_citas_cliente FOREIGN KEY (id_cliente) 
        REFERENCES clientes(id) ON DELETE CASCADE,
    CONSTRAINT fk_citas_servicio FOREIGN KEY (id_servicio) 
        REFERENCES servicios(id) ON DELETE CASCADE,
    CONSTRAINT fk_citas_empleado FOREIGN KEY (id_empleado) 
        REFERENCES empleados(id) ON DELETE CASCADE,
    
    --restriccion de estado
    CONSTRAINT estado_valido CHECK (estado IN ('pendiente', 'confirmada', 'realizada', 'cancelada')),
    
    --restriccion: evitar doble reserva en mismo horario y empleado
    CONSTRAINT citas_unica UNIQUE (id_empleado, fecha_hora)
);

-- 5. INDICES
CREATE INDEX idx_citas_fecha_hora ON citas(fecha_hora);
CREATE INDEX idx_citas_estado ON citas(estado);
CREATE INDEX idx_citas_cliente ON citas(id_cliente);
CREATE INDEX idx_citas_empleado ON citas(id_empleado);
CREATE INDEX idx_citas_servicio ON citas(id_servicio);
CREATE INDEX idx_clientes_apellido ON clientes(apellido);
CREATE INDEX idx_servicios_nombre ON servicios(nombre);
CREATE INDEX idx_empleados_apellido ON empleados(apellido);