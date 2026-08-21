# Fundamentos de MongoDB

## 1. ¿Qué es una base de datos no relacional y qué es MongoDB?

Una base de datos no relacional (NoSQL) es un sistema que almacena información sin obligar a
organizarla en tablas con un esquema fijo ni en relaciones definidas mediante llaves foráneas.
En lugar de filas y columnas, este tipo de bases usa otras estructuras (documentos, pares
clave-valor, grafos o columnas anchas) pensadas para escenarios donde los datos cambian de
forma frecuente o no siempre tienen la misma forma.

MongoDB es una base de datos no relacional del tipo **orientada a documentos**. Guarda la
información en documentos con formato similar a JSON (internamente BSON), agrupados en
colecciones. No exige que todos los documentos de una colección tengan exactamente los mismos
campos, lo que le da flexibilidad frente a un modelo relacional como PostgreSQL.

## 2. ¿Qué son una colección, un documento y un campo?

- **Documento**: es la unidad básica de almacenamiento en MongoDB. Equivale, de forma
  aproximada, a una fila de una tabla relacional, pero se representa como un objeto tipo JSON
  con pares clave-valor, y puede tener estructuras anidadas (objetos dentro de objetos, listas,
  etc.).
- **Campo**: es cada una de las claves dentro de un documento (equivalente aproximado a una
  columna), junto con su valor. A diferencia de una tabla, dos documentos de la misma colección
  no están obligados a tener los mismos campos.
- **Colección**: es un conjunto de documentos, similar en concepto a una tabla, pero sin un
  esquema fijo que todos los documentos deban cumplir.

## 3. Diferencias principales entre una tabla relacional y una colección de documentos

| Aspecto | Tabla relacional (PostgreSQL) | Colección de documentos (MongoDB) |
|---|---|---|
| Esquema | Fijo, definido con `CREATE TABLE` | Flexible, cada documento puede variar |
| Relaciones | Se resuelven con llaves foráneas y JOIN | Se resuelven anidando datos o con referencias manuales |
| Unidad de dato | Fila | Documento tipo JSON/BSON |
| Integridad | Reforzada por el motor (PK, FK, CHECK) | Depende más de la lógica de la aplicación |
| Consultas complejas | SQL con JOIN entre varias tablas | Consultas por documento; los JOIN (`$lookup`) son posibles pero menos naturales |
| Consistencia | Fuerte, transaccional (ACID) por defecto | Configurable; tradicionalmente prioriza disponibilidad y escalabilidad |

## 4. Dos ventajas y dos limitaciones de MongoDB

**Ventajas**
1. Flexibilidad de esquema: permite guardar información variable o que cambia con el tiempo sin
   tener que alterar tablas ni migrar datos existentes.
2. Facilidad para escalar horizontalmente (distribuir datos entre varios servidores), lo que la
   hace útil cuando el volumen de datos crece mucho.

**Limitaciones**
1. Al no exigir un esquema fijo ni relaciones reforzadas por el motor, es más fácil que existan
   inconsistencias o datos duplicados si la aplicación no valida bien la información.
2. Las consultas que combinan información de varias colecciones (equivalentes a un JOIN) son
   más costosas y menos naturales que en una base relacional, sobre todo cuando el modelo de
   datos es muy relacional en esencia.

## 5. ¿Cuándo conviene PostgreSQL y cuándo podría convenir MongoDB?

**Conviene PostgreSQL** cuando los datos tienen una estructura clara y estable, cuando se
necesita garantizar integridad referencial (por ejemplo, que una cita no exista sin un cliente
válido), y cuando se requieren transacciones consistentes y consultas relacionales complejas
con JOIN, como es el caso de este proyecto de agenda de citas.

**Puede convenir MongoDB** cuando la información es variable en estructura, cambia con
frecuencia de forma, o no necesita relacionarse de forma estricta con el resto del modelo; por
ejemplo, registros de eventos, bitácoras, configuraciones o contenido semiestructurado que se
consulta principalmente por sí mismo y no mediante JOIN con otras entidades.

## 6. Dentro del caso elegido (agenda de citas), ¿qué información podría almacenarse en MongoDB?

En el proyecto de agenda de citas, PostgreSQL almacena las entidades centrales y sus relaciones
(clientes, servicios, empleados y citas), donde la integridad referencial es importante.

En MongoDB podría almacenarse información complementaria y variable asociada a cada cita, como
un **historial de actividad** (recordatorios enviados, cambios de estado, comentarios del
cliente o del empleado, calificación del servicio). Esta información no siempre tiene la misma
forma —una cita puede tener cero o varios recordatorios, o comentarios opcionales— por lo que
un documento flexible encaja mejor que agregar columnas fijas a la tabla `citas`.

## 7. Ejemplo de documento JSON

Ejemplo de cómo se vería el historial de una cita del proyecto como documento en MongoDB:

```json
{
  "id_cita_postgres": 15,
  "cliente": "María González",
  "estado_actual": "confirmada",
  "eventos": [
    { "tipo": "creacion", "fecha": "2024-06-01T09:00:00" },
    { "tipo": "recordatorio_enviado", "fecha": "2024-06-01T08:00:00", "canal": "sms" },
    { "tipo": "confirmacion", "fecha": "2024-06-01T08:15:00" }
  ],
  "comentario_cliente": "Puntualidad excelente",
  "calificacion": 5
}
```

`id_cita_postgres` funciona como referencia manual al `id` de la tabla `citas` en PostgreSQL,
que es la forma común de vincular datos entre ambos sistemas cuando se usan de manera
complementaria.
