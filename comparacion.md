# Unidad 6 – Comparación de Rendimiento PostgreSQL vs MongoDB

## Evaluación de Concurrencia, Escalabilidad y Consultas Analíticas

### Integrantes

* Abdul Mauricio Reyes Parra
* Wilmer Ricardo Castro Delgadillo
* Jorge Rolando Maradey Durán

---

# Objetivo

Evaluar el comportamiento de dos motores de bases de datos diferentes:

* PostgreSQL (Modelo Relacional)
* MongoDB (Modelo Documental NoSQL)

utilizando el mismo conjunto de datos de comercio electrónico (Olist E-Commerce Dataset) y ejecutando escenarios equivalentes de:

* Pruebas de concurrencia
* Pruebas de escalabilidad
* Consultas complejas tipo Dashboard
* Reportes analíticos multi-entidad

El objetivo es determinar fortalezas, limitaciones, puntos de quiebre y oportunidades de optimización para cada tecnología.

---

# Arquitecturas Evaluadas

```mermaid
flowchart LR

A[CSV Olist Dataset]

A --> B[PostgreSQL]
A --> C[MongoDB]

B --> D[Consultas SQL]
B --> E[JOIN]
B --> F[GROUP BY]

C --> G[Aggregation Pipeline]
C --> H[$lookup]
C --> I[$group]

D --> J[Resultados]
G --> J
```

---

# Fase 1 – Pruebas de Concurrencia

## Objetivo

Determinar cómo responde cada motor cuando aumenta el número de usuarios concurrentes ejecutando consultas de complejidad creciente.

---

## Resultados PostgreSQL

| Escenario  | Usuarios | TPS   | Latencia |
| ---------- | -------- | ----- | -------- |
| Baja       | 5        | 32,02 | 156 ms   |
| Intermedia | 10       | 14,45 | 692 ms   |
| Alta       | 15       | 2,24  | 6.683 ms |
| Crítica    | 15       | 2,93  | 5.121 ms |

---

## Resultados MongoDB

| Escenario  | Usuarios | TPS  | Latencia   |
| ---------- | -------- | ---- | ---------- |
| Baja       | 5        | 7,26 | 688 ms     |
| Intermedia | 10       | 0,12 | 84.882 ms  |
| Alta       | 15       | 0,07 | 228.430 ms |
| Crítica    | 15       | 0,06 | 262.357 ms |

---

## Comparación

```mermaid
xychart-beta
title "Latencia Fase 1"
x-axis [Baja, Intermedia, Alta, Critica]
y-axis "Milisegundos" 0 --> 270000

bar [156,692,6683,5121]
bar [688,84882,228430,262357]
```

Leyenda:

* Serie 1 = PostgreSQL
* Serie 2 = MongoDB

---

## Hallazgos

### PostgreSQL

El motor relacional mostró un comportamiento significativamente superior.

Las consultas que involucraban múltiples tablas fueron optimizadas por el planificador SQL utilizando índices, estadísticas y estrategias de ejecución especializadas.

---

### MongoDB

Aunque MongoDB no presentó errores, el uso intensivo de:

* `$lookup`
* `$group`
* `$unwind`

generó una degradación extrema.

MongoDB terminó reproduciendo internamente operaciones equivalentes a JOINs relacionales, perdiendo una de sus principales ventajas arquitectónicas.

---

# Fase 2 – Escalabilidad

## Objetivo

Determinar el impacto del crecimiento progresivo del volumen de datos.

---

## PostgreSQL

| Dataset | Latencia  |
| ------- | --------- |
| x1      | 645 ms    |
| x2      | 833 ms    |
| x5      | 5.128 ms  |
| x10     | 12.649 ms |

---

## MongoDB

| Dataset | Latencia   |
| ------- | ---------- |
| x1      | 43.475 ms  |
| x2      | 88.059 ms  |
| x5      | 213.428 ms |
| x10     | 433.779 ms |

---

## Evolución del crecimiento

```mermaid
flowchart LR

A[x1]
--> B[x2]
--> C[x5]
--> D[x10]

A -->|645 ms| P1[PostgreSQL]
B -->|833 ms| P2[PostgreSQL]
C -->|5128 ms| P3[PostgreSQL]
D -->|12649 ms| P4[PostgreSQL]

A -->|43475 ms| M1[MongoDB]
B -->|88059 ms| M2[MongoDB]
C -->|213428 ms| M3[MongoDB]
D -->|433779 ms| M4[MongoDB]
```

---

## Hallazgos

### PostgreSQL

Escaló de forma aceptable.

Aunque la latencia aumentó conforme creció el dataset, el incremento fue controlado y consistente con el volumen procesado.

---

### MongoDB

La latencia creció prácticamente de forma lineal respecto al crecimiento del dataset.

Esto indica que los pipelines de agregación realizaron exploraciones completas sobre grandes cantidades de documentos.

---

# Fase 3 – Dashboards y Reportes Multi-Entidad

## Objetivo

Evaluar consultas típicas de Business Intelligence.

---

## PostgreSQL

| Consulta              | Latencia  |
| --------------------- | --------- |
| Dashboard Categorías  | 1.653 ms  |
| Dashboard Estados     | 1.831 ms  |
| Rentabilidad Vendedor | 1.198 ms  |
| Experiencia Cliente   | 16.560 ms |
| Dashboard Integral    | 12.654 ms |

---

## MongoDB

| Consulta              | Latencia   |
| --------------------- | ---------- |
| Dashboard Categorías  | 84.684 ms  |
| Dashboard Estados     | 76.873 ms  |
| Rentabilidad Vendedor | 87.952 ms  |
| Experiencia Cliente   | 212.989 ms |
| Dashboard Integral    | 257.990 ms |

---

## Complejidad de consultas

```mermaid
flowchart TD

A[Dashboard Integral]

A --> B[Orders]
A --> C[Customers]
A --> D[Products]
A --> E[Order Items]
A --> F[Payments]
A --> G[Reviews]
A --> H[Sellers]

B --> I[JOIN / LOOKUP]
C --> I
D --> I
E --> I
F --> I
G --> I
H --> I

I --> J[Agregaciones]
```

---

# Análisis Arquitectónico

## PostgreSQL

Fortalezas observadas:

* Optimización automática de JOINs.
* Índices B-Tree altamente eficientes.
* Excelente desempeño para consultas analíticas.
* Menor latencia.
* Mayor throughput.

Debilidades:

* Mayor complejidad de escalamiento horizontal.
* Dependencia de estructuras relacionales.

---

## MongoDB

Fortalezas observadas:

* Flexibilidad del modelo documental.
* Facilidad para almacenar información heterogénea.
* Ausencia de errores durante todas las pruebas.

Debilidades:

* Penalización severa al utilizar múltiples `$lookup`.
* Elevada latencia en escenarios analíticos.
* Escalabilidad limitada cuando se mantiene un modelo relacional dentro de una base documental.

---

# Cuellos de Botella Identificados

```mermaid
mindmap
root((Cuellos de Botella))

  MongoDB
    Lookups Multiples
    Aggregation Pipeline
    Group
    Sort
    Unwind

  PostgreSQL
    Dataset x10
    Consultas Analiticas Pesadas

  Ambos
    Crecimiento Dataset
    Agregaciones Complejas
```

---

# Conclusiones

## PostgreSQL

PostgreSQL fue el motor con mejor desempeño en todos los escenarios evaluados.

Las consultas analíticas y los reportes complejos obtuvieron latencias significativamente menores gracias a la optimización de JOINs, índices y planes de ejecución.

El motor demostró ser especialmente adecuado para sistemas orientados a reporting, inteligencia de negocios y análisis transaccional complejo.

---

## MongoDB

MongoDB mantuvo estabilidad funcional durante todas las pruebas, sin registrar errores ni pérdidas de información.

Sin embargo, la utilización de un modelo altamente normalizado obligó al uso intensivo de `$lookup`, provocando tiempos de respuesta extremadamente altos.

Los resultados sugieren que MongoDB requiere una remodelación documental basada en desnormalización y colecciones agregadas para alcanzar niveles de rendimiento comparables.

---

# Recomendación Final

Para este caso de uso específico, caracterizado por:

* Relaciones complejas.
* Múltiples entidades.
* Consultas analíticas.
* Dashboards ejecutivos.
* Reportes multi-tabla.

PostgreSQL resulta la alternativa más adecuada.

MongoDB sería una opción competitiva únicamente si se rediseña el modelo hacia un enfoque documental puro, eliminando la dependencia excesiva de relaciones entre colecciones.

# Determinación del Ganador por Categoría

Uno de los objetivos de esta actividad consistió en comparar empíricamente PostgreSQL y MongoDB utilizando exactamente el mismo conjunto de datos, los mismos escenarios funcionales y métricas equivalentes.

La siguiente tabla resume el motor ganador para cada criterio evaluado.

| Aspecto Evaluado | PostgreSQL | MongoDB | Ganador |
|------------------|------------|----------|----------|
| Concurrencia | ✅ | ❌ | PostgreSQL |
| Throughput (TPS) | ✅ | ❌ | PostgreSQL |
| Latencia promedio | ✅ | ❌ | PostgreSQL |
| Consultas multi-entidad | ✅ | ❌ | PostgreSQL |
| Dashboards analíticos | ✅ | ❌ | PostgreSQL |
| Escalabilidad para este modelo | ✅ | ❌ | PostgreSQL |
| Flexibilidad de esquema | ❌ | ✅ | MongoDB |
| Facilidad para datos semiestructurados | ❌ | ✅ | MongoDB |
| Adaptación a cambios de estructura | ❌ | ✅ | MongoDB |
| Integridad relacional | ✅ | ❌ | PostgreSQL |
| Capacidad de agregación compleja | ✅ | ❌ | PostgreSQL |
| Madurez para reporting | ✅ | ❌ | PostgreSQL |

---

```mermaid
quadrantChart
    title Comparación PostgreSQL vs MongoDB para Ecommify
    x-axis Bajo Rendimiento --> Alto Rendimiento
    y-axis Baja Adecuación --> Alta Adecuación

    quadrant-1 Excelente Opción
    quadrant-2 Adecuado con Ajustes
    quadrant-3 No Recomendado
    quadrant-4 Parcialmente Adecuado

    PostgreSQL: [0.90, 0.95]
    MongoDB: [0.35, 0.60]
```

---

# Justificación Basada en Evidencia Empírica

La selección del motor ganador no se realizó a partir de opiniones o características teóricas de cada tecnología, sino utilizando los resultados obtenidos durante las pruebas ejecutadas sobre el proyecto Ecommify.

## 1. Ganador en Concurrencia: PostgreSQL

### Evidencia

#### PostgreSQL

| Escenario | TPS |
|------------|------------|
| Baja | 32,02 |
| Intermedia | 14,45 |
| Alta | 2,24 |
| Crítica | 2,93 |

#### MongoDB

| Escenario | TPS |
|------------|------------|
| Baja | 7,26 |
| Intermedia | 0,12 |
| Alta | 0,07 |
| Crítica | 0,06 |

### Justificación

PostgreSQL procesó aproximadamente 4,4 veces más operaciones por segundo en escenarios de baja concurrencia y más de 20 veces más operaciones en escenarios complejos.

Esto demuestra una mayor capacidad para atender múltiples usuarios simultáneamente.

**Ganador: PostgreSQL**

---

## 2. Ganador en Latencia

### Evidencia

#### Mejor escenario

PostgreSQL:

```text
156 ms
```

MongoDB:

```text
688 ms
```

#### Peor escenario

PostgreSQL:

```text
12.649 ms
```

MongoDB:

```text
262.357 ms
```

### Justificación

Las consultas complejas ejecutadas en MongoDB tardaron hasta:

```text
20 veces más
```

que las mismas consultas ejecutadas sobre PostgreSQL.

La principal causa identificada fue el uso intensivo de:

- $lookup
- $group
- $unwind

que obligan a MongoDB a reconstruir relaciones similares a los JOIN relacionales.

**Ganador: PostgreSQL**

---

## 3. Ganador en Dashboards y Reportes

### Evidencia

Dashboard Integral del Negocio

PostgreSQL:

```text
12.654 ms
```

MongoDB:

```text
257.990 ms
```

Reporte de Experiencia del Cliente

PostgreSQL:

```text
16.560 ms
```

MongoDB:

```text
212.989 ms
```

### Justificación

Los dashboards corporativos requieren tiempos de respuesta reducidos para generar indicadores de negocio en tiempo real.

PostgreSQL obtuvo resultados entre:

```text
13x y 20x mejores
```

que MongoDB.

**Ganador: PostgreSQL**

---

## 4. Ganador en Escalabilidad para Ecommify

### Evidencia

Dataset x10

PostgreSQL:

```text
12.649 ms
```

MongoDB:

```text
433.779 ms
```

### Justificación

Aunque ambos motores escalaron funcionalmente sin errores, PostgreSQL mantuvo tiempos de respuesta significativamente menores.

MongoDB mostró crecimiento casi lineal de la latencia conforme aumentó el volumen de datos.

**Ganador: PostgreSQL**

---

## 5. Ganador en Flexibilidad del Modelo

### Evidencia

MongoDB permite:

- Esquema dinámico.
- Documentos heterogéneos.
- Evolución rápida de estructuras.
- Menor necesidad de migraciones.

### Justificación

Para dominios con datos altamente variables o semiestructurados, MongoDB ofrece ventajas importantes.

Sin embargo, estas ventajas no fueron determinantes para Ecommify debido a que el modelo de negocio es altamente relacional.

**Ganador: MongoDB**

---

# Veredicto Final para Ecommify

```mermaid
flowchart TD

A[Modelo Ecommify]

A --> B[Clientes]
A --> C[Pedidos]
A --> D[Pagos]
A --> E[Productos]
A --> F[Vendedores]
A --> G[Reviews]

B --> H[Relaciones Complejas]
C --> H
D --> H
E --> H
F --> H
G --> H

H --> I[JOINs Frecuentes]
I --> J[Analítica]
J --> K[Dashboards]

K --> L[PostgreSQL]
```

## Decisión Final

**PostgreSQL es el motor ganador para Ecommify.**

### Razones

1. Menor latencia en todos los escenarios.
2. Mayor throughput.
3. Mejor comportamiento bajo concurrencia.
4. Mejor desempeño en dashboards.
5. Mejor desempeño en reportes analíticos.
6. Escalabilidad superior para el modelo de datos utilizado.
7. Aprovecha de forma natural las relaciones existentes entre clientes, pedidos, productos, pagos y vendedores.

MongoDB únicamente podría competir en este escenario si el modelo fuese rediseñado completamente bajo principios documentales, eliminando la dependencia de relaciones entre colecciones y reemplazando los `$lookup` por documentos embebidos y colecciones preagregadas.
