# Proyecto Final — Administración de Bases de Datos (PostgreSQL)

## Agenda de Citas


**Proyecto:** Administración de una base de datos PostgreSQL — Caso: Agenda de citas
**Materia:** Administración de Bases de Datos
**Integrante(s):** 
_Rosales Garcia Matías Manuel_
_Rivas García Gregorio_

## 2. Descripción breve del caso y objetivo de la base de datos

El proyecto modela una **agenda de citas** para un negocio de servicios (por ejemplo, una
clínica, un salón de belleza o un consultorio) donde clientes reservan citas para un servicio
específico con un empleado determinado.

El objetivo de la base de datos es administrar de forma centralizada:

- Los **clientes** que solicitan citas.
- Los **servicios** disponibles (duración y precio).
- Los **empleados** que atienden las citas.
- Las **citas** en sí, evitando que un mismo empleado tenga dos citas encimadas en el mismo
  horario.

## 3. Diagrama o imagen del modelo relacional

```
clientes                  servicios                empleados
---------                 ---------                ---------
id (PK)                   id (PK)                  id (PK)
nombre                    nombre                   nombre
apellido                  descripcion               apellido
telefono                  duracion_minutos          especialidad
email (UNIQUE)            precio                    telefono
fecha_registro            activo                    email (UNIQUE)
activo                                              activo
                                                     fecha_contratacion
      \                        |                        /
       \                       |                       /
        \                      v                      /
                          citas
                          ---------
                          id (PK)
                          id_cliente  (FK -> clientes.id)
                          id_servicio (FK -> servicios.id)
                          id_empleado (FK -> empleados.id)
                          fecha_hora
                          duracion_minutos
                          estado  (pendiente | confirmada | realizada | cancelada)
                          notas
                          fecha_creacion
                          UNIQUE (id_empleado, fecha_hora)
```

`citas` es la tabla central: se relaciona con `clientes`, `servicios` y `empleados` mediante
llaves foráneas. La restricción `UNIQUE (id_empleado, fecha_hora)` evita que un empleado tenga
dos citas al mismo tiempo.

## 4. Requisitos para ejecutar el proyecto

- PostgreSQL 14 o superior (probado con PostgreSQL 18).
- Cliente `psql` o una herramienta como pgAdmin.
- Utilidades `pg_dump` / `pg_restore` disponibles en el PATH (para respaldo y restauración).

## 5. Orden de ejecución de los scripts SQL

Ejecutar los scripts de la carpeta `sql/` en este orden, contra la base `agenda_citas`:

1. `sql/01_creacion.sql` — crea las tablas, llaves primarias/foráneas, restricciones e índices.
2. `sql/02_datos.sql` — inserta los datos de prueba (clientes, servicios, empleados y citas).
3. `sql/03_usuarios_permisos.sql` — crea los roles y usuarios `usuario_consulta` y
   `usuario_captura`, y asigna/revoca permisos.
4. `sql/04_consultas.sql` — contiene las consultas útiles del caso, incluida una con JOIN.
5. `sql/05_calidad_monitoreo.sql` — consultas de calidad de datos, monitoreo del servidor y un
   `EXPLAIN` sobre la consulta principal con JOIN.

Ejemplo de ejecución por línea de comandos:

```bash
psql -U postgres -d agenda_citas -f sql/01_creacion.sql
psql -U postgres -d agenda_citas -f sql/02_datos.sql
psql -U postgres -d agenda_citas -f sql/03_usuarios_permisos.sql
psql -U postgres -d agenda_citas -f sql/04_consultas.sql
psql -U postgres -d agenda_citas -f sql/05_calidad_monitoreo.sql
```

## 6. Procedimientos de respaldo, restauración, importación, exportación y automatización

**Respaldo (backup):**

```bash
pg_dump -U postgres -h localhost -F c -f respaldo_restauracion/agenda_citas.backup agenda_citas
```

Se generó el archivo `respaldo_restauracion/agenda_citas.backup` con `pg_dump` en formato
comprimido personalizado (`-F c`).

**Restauración**, sobre una base distinta (por ejemplo `agenda_citas_restaurada`):

```bash
createdb -U postgres agenda_citas_restaurada
pg_restore -U postgres -h localhost -d agenda_citas_restaurada respaldo_restauracion/agenda_citas.backup
```

**Importación y exportación** (`importacion_exportacion/`):

- Exportación de una tabla a CSV:
  ```bash
  psql -U postgres -d agenda_citas -c "\copy clientes TO 'importacion_exportacion/clientes_exportados.csv' CSV HEADER"
  ```
- Importación de un CSV de ejemplo:
  ```bash
  psql -U postgres -d agenda_citas -c "\copy clientes(nombre,apellido,telefono,email,fecha_registro,activo) FROM 'importacion_exportacion/clientes_importar.csv' CSV HEADER"
  ```

**Automatización** (`automatizacion/`):

El script `automatizacion/respaldo_automatico.bat` ejecuta un respaldo de la base con `pg_dump`
de forma automática (sin intervención manual salvo la contraseña), generando
`automatizacion/agenda_citas_automatico.backup`. Puede programarse en el Programador de tareas
de Windows para correr periódicamente.

## 7. Explicación de las pruebas de usuarios, monitoreo y calidad

**Usuarios y permisos** (`sql/03_usuarios_permisos.sql`): se crearon dos roles con privilegio
mínimo:
- `usuario_consulta`: solo `SELECT` sobre todas las tablas (no puede insertar, actualizar,
  borrar ni usar secuencias).
- `usuario_captura`: `SELECT`, `INSERT`, `UPDATE` y `DELETE` sobre `citas`, además de uso de
  secuencias para poder insertar registros nuevos.

Se verificaron con una consulta sobre `information_schema.role_table_grants`.

**Monitoreo** (`sql/05_calidad_monitoreo.sql`): se consultó el tamaño de la base y de cada
tabla, el número de conexiones activas y el número de registros por tabla. Además se aplicó
`EXPLAIN` a la consulta principal con JOIN (citas + clientes + servicios + empleados filtrando
por estado) para revisar el plan de ejecución que usa PostgreSQL.

**Calidad de datos**: se incluyeron consultas para detectar posibles problemas: valores nulos en
`clientes`, correos duplicados o con formato inválido, teléfonos vacíos, citas que referencian
clientes/servicios/empleados inexistentes, precios o duraciones inválidas, estados de cita fuera
del catálogo permitido, y posibles citas duplicadas (mismo empleado y mismo horario).

## 8. Enlace a la sección teórica de MongoDB

Ver [`teoria_mongodb/fundamentos.md`](teoria_mongodb/fundamentos.md).

## 9. Conclusiones y fuentes consultadas

**Conclusiones**

El proyecto permitió aplicar de forma práctica las tareas centrales de administración de una
base de datos PostgreSQL: diseño de un modelo relacional con restricciones de integridad,
manejo de usuarios con privilegio mínimo, respaldo/restauración, importación/exportación de
datos, automatización de una tarea de mantenimiento y revisión de calidad y desempeño de las
consultas. Comparar este enfoque relacional con los fundamentos de MongoDB ayudó a identificar
en qué casos conviene un modelo estricto con relaciones (como esta agenda de citas) y en qué
casos un modelo de documentos flexible resulta más conveniente.

**Fuentes consultadas**

- Documentación oficial de PostgreSQL: https://www.postgresql.org/docs/
- Documentación oficial de MongoDB: https://www.mongodb.com/docs/
- Apoyo de IA para consulta, creación de registros y redacciones.
