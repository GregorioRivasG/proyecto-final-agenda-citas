# Procedimiento de respaldo y restauración

## 1. Respaldo (backup)

Se generó un respaldo de la base `agenda_citas` usando `pg_dump` en formato comprimido
personalizado (`-F c`), que permite restaurar con `pg_restore` y es más compacto que un `.sql`
plano.

```bash
pg_dump -U postgres -h localhost -p 5432 -F c -f respaldo_restauracion/agenda_citas.backup agenda_citas
```

- `-U postgres` → usuario que ejecuta el respaldo.
- `-h localhost -p 5432` → servidor y puerto de PostgreSQL.
- `-F c` → formato personalizado (comprimido, compatible con `pg_restore`).
- `-f respaldo_restauracion/agenda_citas.backup` → ruta y nombre del archivo de salida.
- `agenda_citas` → base de datos que se respalda.

**Resultado:** archivo `respaldo_restauracion/agenda_citas.backup`, que contiene la estructura
(tablas, restricciones, índices) y los datos de las tablas `clientes`, `servicios`, `empleados`
y `citas`.

## 2. Restauración en una base distinta

Para comprobar que el respaldo funciona, se restauró en una base nueva, distinta a la
original (`agenda_citas_restaurada`), sin tocar la base original.

```bash
# 1. Crear la base destino, vacía
createdb -U postgres agenda_citas_restaurada

# 2. Restaurar el respaldo dentro de esa base
pg_restore -U postgres -h localhost -p 5432 -d agenda_citas_restaurada respaldo_restauracion/agenda_citas.backup
```

- `createdb` → crea una base vacía donde se va a restaurar el respaldo.
- `pg_restore -d agenda_citas_restaurada` → indica la base destino de la restauración.
- El archivo `.backup` ya trae la estructura y los datos, por lo que no es necesario ejecutar
  antes los scripts de `sql/01_creacion.sql` ni `sql/02_datos.sql`.

## 3. Verificación del resultado

Después de restaurar, se compararon los conteos de registros entre la base original y la
restaurada para confirmar que coinciden:

```bash
psql -U postgres -d agenda_citas -c "SELECT COUNT(*) FROM citas;"
psql -U postgres -d agenda_citas_restaurada -c "SELECT COUNT(*) FROM citas;"
```

Si ambos conteos son iguales (y lo mismo para `clientes`, `servicios` y `empleados`), la
restauración se considera exitosa.

## 4. Notas

- El archivo `.backup` en este repositorio corresponde a un respaldo de ejemplo con datos
  ficticios, para fines de evidencia. No contiene contraseñas reales ni información personal.
- El respaldo automático (`automatizacion/respaldo_automatico.bat`) usa este mismo comando de
  `pg_dump`, pero se ejecuta sin intervención manual salvo la contraseña definida en la
  variable `PGPASSWORD`.
