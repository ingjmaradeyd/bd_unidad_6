# README 02 – Análisis Arquitectónico PostgreSQL vs MongoDB para Ecommify

## Evaluación de Expectativas, Decisiones Tecnológicas y Viabilidad Arquitectónica

### Integrantes

- Abdul Mauricio Reyes Parra
- Wilmer Ricardo Castro Delgadillo
- Jorge Rolando Maradey Durán

---

# 1. Propósito del Análisis

Este segundo README complementa la comparación de rendimiento entre PostgreSQL y MongoDB para el caso Ecommify. Su objetivo no es solamente determinar cuál tecnología obtuvo mejores métricas, sino analizar arquitectónicamente en qué casos cada motor superó expectativas, en qué módulos pudo haberse elegido una tecnología no adecuada y si sería viable construir Ecommify como una solución completamente relacional o completamente NoSQL.

El análisis se basa en los resultados empíricos obtenidos durante las pruebas de:

- Concurrencia.
- Escalabilidad con datasets crecientes.
- Dashboards y reportes multi-entidad.
- Latencia promedio.
- Throughput.
- Estabilidad funcional.
- Degradación ante consultas complejas.

---

# 2. Contexto Funcional de Ecommify

Ecommify representa una plataforma de comercio electrónico donde interactúan múltiples entidades de negocio:

- Clientes.
- Pedidos.
- Productos.
- Vendedores.
- Pagos.
- Reseñas.
- Categorías.
- Ítems de pedido.

Estas entidades tienen relaciones fuertes entre sí. Por ejemplo, un pedido pertenece a un cliente, contiene productos, está asociado a pagos, puede tener reseñas y se relaciona con vendedores. Por esa razón, el caso Ecommify combina necesidades transaccionales y analíticas.

```mermaid
flowchart TD
    A[Ecommify]

    A --> B[Clientes]
    A --> C[Pedidos]
    A --> D[Productos]
    A --> E[Vendedores]
    A --> F[Pagos]
    A --> G[Reseñas]
    A --> H[Categorías]
    A --> I[Ítems de Pedido]

    C --> B
    C --> I
    I --> D
    I --> E
    C --> F
    C --> G
    D --> H
```

---

# 3. Casos donde cada tecnología superó expectativas

## 3.1 PostgreSQL superó expectativas en consultas relacionales y analíticas

PostgreSQL superó expectativas en las pruebas que involucraban relaciones entre múltiples tablas, agregaciones, agrupamientos y reportes complejos. Esto se evidenció especialmente en los escenarios de dashboards y reportes multi-tabla.

### Evidencia empírica

| Escenario | PostgreSQL | MongoDB |
|---|---:|---:|
| Dashboard ventas por categoría | 1.653 ms | 84.684 ms |
| Dashboard ventas por estado | 1.831 ms | 76.873 ms |
| Rentabilidad por vendedor | 1.198 ms | 87.952 ms |
| Experiencia del cliente | 16.560 ms | 212.989 ms |
| Dashboard integral de negocio | 12.654 ms | 257.990 ms |

### Explicación

PostgreSQL está diseñado para trabajar naturalmente con modelos normalizados. Su optimizador de consultas puede decidir cómo ejecutar joins, agrupamientos, filtros y ordenamientos usando estadísticas, índices y planes de ejecución. En Ecommify, donde las entidades están fuertemente relacionadas, este comportamiento fue altamente favorable.

```mermaid
flowchart LR
    A[Consulta SQL]
    A --> B[Optimizador PostgreSQL]
    B --> C[Uso de Índices]
    B --> D[Plan de JOIN]
    B --> E[Agregaciones]
    C --> F[Menor Latencia]
    D --> F
    E --> F
```

### Conclusión

PostgreSQL superó expectativas en escenarios donde el negocio requiere reportes analíticos confiables, consistencia relacional y consultas multi-entidad. Para Ecommify, esto representa la mayoría de los procesos críticos de reporting y análisis comercial.

---

## 3.2 PostgreSQL superó expectativas en throughput bajo carga baja e intermedia

En las pruebas de concurrencia, PostgreSQL obtuvo valores de throughput superiores a MongoDB, especialmente en cargas bajas e intermedias.

### Evidencia empírica

| Intensidad | PostgreSQL TPS | MongoDB TPS | Ganador |
|---|---:|---:|---|
| Baja | 32,02 | 7,26 | PostgreSQL |
| Intermedia | 14,45 | 0,12 | PostgreSQL |
| Alta | 2,24 | 0,07 | PostgreSQL |
| Crítica | 2,93 | 0,06 | PostgreSQL |

### Explicación

En este caso, PostgreSQL procesó más operaciones por segundo porque las consultas estaban alineadas con su modelo relacional. Las relaciones entre pedidos, clientes, productos, pagos y vendedores son naturales para SQL. MongoDB, en cambio, tuvo que reconstruir relaciones entre colecciones usando `$lookup`, lo cual incrementó el costo computacional.

```mermaid
xychart-beta
    title "Throughput por Intensidad de Carga"
    x-axis [Baja, Intermedia, Alta, Critica]
    y-axis "TPS" 0 --> 35
    bar [32.02, 14.45, 2.24, 2.93]
    bar [7.26, 0.12, 0.07, 0.06]
```

Leyenda:

- Serie 1: PostgreSQL.
- Serie 2: MongoDB.

---

## 3.3 MongoDB superó expectativas en estabilidad funcional

Aunque MongoDB presentó latencias muy altas en consultas complejas, mantuvo estabilidad funcional durante las pruebas. No se observaron errores de ejecución en los escenarios analizados.

### Evidencia empírica

| Fase | Errores MongoDB | Resultado |
|---|---:|---|
| Concurrencia | 0 | Estable |
| Escalabilidad | 0 | Estable |
| Queries complejas | 0 | Estable |

### Explicación

MongoDB logró completar las operaciones incluso en escenarios donde la latencia fue crítica. Esto indica que el motor pudo procesar los pipelines de agregación sin fallar, aunque con tiempos de respuesta no adecuados para un sistema interactivo.

```mermaid
flowchart TD
    A[MongoDB]
    A --> B[Alta Latencia]
    A --> C[0 Errores]
    A --> D[Procesamiento Completo]
    B --> E[No óptimo para dashboards en tiempo real]
    C --> F[Estabilidad funcional]
    D --> F
```

### Conclusión

MongoDB superó expectativas en resiliencia funcional, ya que no presentó errores aun cuando las consultas eran pesadas. Sin embargo, estabilidad no significa buen rendimiento. Para Ecommify, MongoDB requiere rediseño documental antes de ser considerado viable para dashboards o reportes críticos.

---

## 3.4 MongoDB superó expectativas en flexibilidad del modelo

Aunque las pruebas de rendimiento favorecieron a PostgreSQL, MongoDB conserva una fortaleza importante: la flexibilidad estructural.

### Casos donde MongoDB podría destacar

| Caso | Razón |
|---|---|
| Catálogos con atributos variables | Permite productos con estructuras diferentes sin alterar esquema global. |
| Eventos de navegación | Maneja documentos semiestructurados de comportamiento de usuario. |
| Logs de actividad | Tolera campos variables y crecimiento rápido. |
| Preferencias de usuario | Permite estructuras personalizadas por cliente. |
| Datos no rígidos | Reduce necesidad de migraciones frecuentes. |

### Explicación

Si Ecommify necesitara almacenar productos con atributos muy distintos entre categorías, por ejemplo tecnología, ropa, hogar o vehículos, MongoDB permitiría modelar cada producto con campos diferentes sin modificar tablas ni ejecutar migraciones de esquema.

```mermaid
flowchart LR
    A[Producto]
    A --> B[Electrónica]
    A --> C[Ropa]
    A --> D[Hogar]

    B --> B1[RAM, CPU, Pantalla]
    C --> C1[Talla, Color, Material]
    D --> D1[Medidas, Peso, Garantía]

    B1 --> E[MongoDB Flexible]
    C1 --> E
    D1 --> E
```

### Conclusión

MongoDB superó expectativas desde la perspectiva de adaptabilidad estructural. No obstante, esta ventaja no se reflejó en rendimiento porque el modelo usado en las pruebas conservó una estructura altamente relacional.

---

# 4. Evaluación de módulos donde pudo elegirse la tecnología incorrecta

## 4.1 Módulos donde PostgreSQL fue la elección correcta

### Módulo de pedidos

Los pedidos tienen relaciones directas con clientes, pagos, productos, vendedores y reseñas. Además, requieren consistencia transaccional.

| Requerimiento | Tecnología recomendada | Justificación |
|---|---|---|
| Integridad de pedidos | PostgreSQL | Requiere consistencia y relaciones fuertes. |
| Relación pedido-cliente | PostgreSQL | Naturalmente modelable con claves foráneas. |
| Relación pedido-pago | PostgreSQL | Se beneficia de integridad referencial. |
| Reportes de órdenes | PostgreSQL | Mejor desempeño en joins y agregaciones. |

```mermaid
flowchart TD
    A[Módulo Pedidos]
    A --> B[Cliente]
    A --> C[Pago]
    A --> D[Ítems]
    A --> E[Reseña]
    A --> F[Requiere Consistencia]
    F --> G[PostgreSQL]
```

### Decisión

PostgreSQL fue la tecnología correcta para pedidos.

---

## 4.2 Módulo de pagos

El módulo de pagos debe preservar consistencia, trazabilidad y exactitud. En un ecommerce, los pagos no deben quedar inconsistentes frente al pedido.

| Requerimiento | Tecnología recomendada | Justificación |
|---|---|---|
| Exactitud financiera | PostgreSQL | Mejor soporte transaccional ACID. |
| Auditoría | PostgreSQL | Consultas consistentes y trazables. |
| Reportes por tipo de pago | PostgreSQL | Mejor rendimiento analítico observado. |

### Decisión

PostgreSQL fue la tecnología correcta para pagos.

---

## 4.3 Módulo de dashboards y reportes

Los resultados muestran que PostgreSQL fue claramente superior para dashboards y reportes multi-entidad.

| Consulta | PostgreSQL | MongoDB | Tecnología adecuada |
|---|---:|---:|---|
| Dashboard integral | 12.654 ms | 257.990 ms | PostgreSQL |
| Experiencia cliente | 16.560 ms | 212.989 ms | PostgreSQL |
| Ventas por categoría | 1.653 ms | 84.684 ms | PostgreSQL |

### Decisión

Si se eligiera MongoDB para dashboards en el modelo actual, sería una decisión incorrecta. MongoDB solo sería viable si se crean colecciones preagregadas o documentos embebidos diseñados específicamente para lectura analítica.

---

## 4.4 Módulos donde MongoDB podría ser mejor elección

### Catálogo de productos flexible

El catálogo de productos puede cambiar frecuentemente. Algunos productos tienen atributos que otros no comparten.

| Módulo | Tecnología recomendada | Justificación |
|---|---|---|
| Catálogo flexible | MongoDB | Maneja atributos variables. |
| Datos enriquecidos de producto | MongoDB | Permite documentos anidados. |
| Historial de eventos | MongoDB | Adecuado para documentos semiestructurados. |
| Logs y tracking | MongoDB | Alta flexibilidad y escritura simple. |

```mermaid
flowchart TD
    A[Módulos candidatos para MongoDB]
    A --> B[Catálogo Flexible]
    A --> C[Eventos de Usuario]
    A --> D[Logs]
    A --> E[Preferencias]
    A --> F[Tracking de Navegación]
```

### Decisión

MongoDB no fue incorrecto como tecnología en sí, pero sí fue incorrecto usarlo con un modelo relacional replicado. Para que MongoDB sea adecuado, el diseño debe cambiar hacia documentos embebidos, preagregaciones y consultas orientadas al patrón de acceso.

---

# 5. Viabilidad de una arquitectura 100% relacional

## 5.1 Ventajas de una arquitectura 100% PostgreSQL

Una arquitectura completamente relacional sería viable para Ecommify porque el dominio tiene relaciones fuertes, operaciones transaccionales y necesidades analíticas complejas.

### Ventajas

| Ventaja | Explicación |
|---|---|
| Integridad referencial | Garantiza consistencia entre clientes, pedidos, pagos y productos. |
| Mejor rendimiento en reportes | Las pruebas demostraron menor latencia. |
| Madurez SQL | Permite consultas complejas y optimización avanzada. |
| Soporte transaccional | Adecuado para pagos y pedidos. |
| Normalización | Reduce duplicidad y mantiene consistencia. |

```mermaid
flowchart LR
    A[Arquitectura 100% Relacional]
    A --> B[Pedidos]
    A --> C[Pagos]
    A --> D[Clientes]
    A --> E[Productos]
    A --> F[Reportes]
    F --> G[Viable]
```

## 5.2 Riesgos de una arquitectura 100% relacional

Aunque PostgreSQL fue el ganador general, una arquitectura 100% relacional también tiene limitaciones.

| Riesgo | Impacto |
|---|---|
| Menor flexibilidad de esquema | Cambios frecuentes en productos pueden requerir migraciones. |
| Catálogos heterogéneos | Atributos muy variables pueden generar tablas complejas o columnas nulas. |
| Escalamiento horizontal | Puede requerir particionamiento, réplicas o arquitectura adicional. |
| Eventos y logs | No siempre es la mejor opción para datos semiestructurados masivos. |

## 5.3 Conclusión sobre 100% relacional

Para el contexto específico de Ecommify evaluado en las pruebas, una arquitectura 100% relacional es viable y recomendable si el objetivo principal es consistencia, reporting, dashboards y procesamiento transaccional. Sin embargo, podría perder flexibilidad en módulos de catálogo dinámico, eventos y personalización.

---

# 6. Viabilidad de una arquitectura 100% NoSQL

## 6.1 Ventajas de una arquitectura 100% MongoDB

Una arquitectura 100% NoSQL podría ser atractiva si Ecommify priorizara flexibilidad, documentos heterogéneos y evolución rápida del modelo.

| Ventaja | Explicación |
|---|---|
| Esquema flexible | Permite cambios rápidos sin migraciones rígidas. |
| Documentos embebidos | Reduce consultas entre colecciones si se diseña correctamente. |
| Catálogo dinámico | Adecuado para productos con atributos variables. |
| Eventos y logs | Buen ajuste para estructuras semiestructuradas. |

```mermaid
flowchart LR
    A[Arquitectura 100% NoSQL]
    A --> B[Catálogo Flexible]
    A --> C[Eventos]
    A --> D[Preferencias]
    A --> E[Documentos Embebidos]
    E --> F[Viable parcialmente]
```

## 6.2 Riesgos de una arquitectura 100% NoSQL

Los resultados empíricos muestran que una arquitectura 100% NoSQL no sería recomendable si se conserva el modelo actual.

| Riesgo | Evidencia |
|---|---|
| Alta latencia en dashboards | MongoDB alcanzó 257.990 ms en dashboard integral. |
| Bajo throughput | MongoDB cayó hasta 0,06 TPS en carga crítica. |
| Uso excesivo de `$lookup` | Penalizó consultas multi-entidad. |
| Duplicidad de datos | La desnormalización requiere gobernanza. |
| Consistencia compleja | Pedidos y pagos requieren control cuidadoso. |

## 6.3 Conclusión sobre 100% NoSQL

Una arquitectura 100% NoSQL no es recomendable para Ecommify bajo el modelo probado, porque el dominio evaluado tiene relaciones fuertes y necesidades analíticas complejas. MongoDB sería viable únicamente con un rediseño profundo basado en documentos embebidos y colecciones preagregadas.

---

# 7. Arquitectura recomendada: enfoque híbrido

La mejor alternativa para Ecommify no necesariamente es elegir un único motor para todos los casos. Los resultados sugieren que una arquitectura híbrida permitiría aprovechar las fortalezas de ambas tecnologías.

```mermaid
flowchart TD
    A[Ecommify]

    A --> B[PostgreSQL]
    A --> C[MongoDB]

    B --> B1[Pedidos]
    B --> B2[Pagos]
    B --> B3[Clientes]
    B --> B4[Reportes Financieros]
    B --> B5[Dashboards Relacionales]

    C --> C1[Catálogo Flexible]
    C --> C2[Eventos de Usuario]
    C --> C3[Logs]
    C --> C4[Preferencias]
    C --> C5[Documentos Enriquecidos]

    B --> D[Consistencia y Analítica]
    C --> E[Flexibilidad y Escalabilidad Documental]
```

## Distribución recomendada por módulo

| Módulo | Tecnología recomendada | Justificación |
|---|---|---|
| Clientes | PostgreSQL | Relación fuerte con pedidos. |
| Pedidos | PostgreSQL | Requiere consistencia transaccional. |
| Pagos | PostgreSQL | Requiere exactitud financiera. |
| Ítems de pedido | PostgreSQL | Alta relación con pedidos, productos y vendedores. |
| Dashboards financieros | PostgreSQL | Mejor desempeño empírico. |
| Reportes comerciales | PostgreSQL | Mejor latencia y throughput. |
| Catálogo flexible | MongoDB | Puede requerir atributos dinámicos. |
| Eventos de navegación | MongoDB | Datos semiestructurados. |
| Logs de aplicación | MongoDB | Escritura flexible y estructura variable. |
| Preferencias de usuario | MongoDB | Documentos personalizados. |

---

# 8. Evaluación final

```mermaid
mindmap
  root((Decisión Arquitectónica Ecommify))
    PostgreSQL
      Ganador en rendimiento
      Ganador en concurrencia
      Ganador en dashboards
      Ganador en reportes
      Mejor para pagos
      Mejor para pedidos
    MongoDB
      Mejor flexibilidad
      Mejor para catálogo dinámico
      Mejor para logs
      Mejor para eventos
      Requiere desnormalización
    Arquitectura Híbrida
      Recomendada
      Combina consistencia y flexibilidad
      Reduce riesgo tecnológico
```

---

# 9. Conclusión general

A partir de los resultados obtenidos, PostgreSQL superó las expectativas en los módulos centrales de Ecommify, especialmente en pedidos, pagos, reportes y dashboards. Su desempeño fue superior en latencia, throughput y consultas multi-entidad.

MongoDB superó expectativas en estabilidad funcional y flexibilidad estructural, pero no en rendimiento analítico cuando se utilizó con un modelo altamente normalizado. El problema no fue MongoDB como tecnología, sino el uso de un diseño relacional dentro de una base documental.

Una arquitectura 100% relacional es viable para Ecommify y fue la mejor opción según la evidencia empírica. No obstante, una arquitectura híbrida sería más estratégica si el sistema necesita manejar catálogos dinámicos, eventos, logs o información semiestructurada.

Una arquitectura 100% NoSQL no se recomienda para el modelo evaluado, salvo que se rediseñe completamente el modelo documental para evitar `$lookup`, usar documentos embebidos y crear colecciones agregadas orientadas a dashboards.

