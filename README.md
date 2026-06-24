# Unidad 6 — Ecommify: Comparación PostgreSQL vs MongoDB

## Objetivo del trabajo

Este proyecto implementa y documenta una evaluación comparativa entre **PostgreSQL/Supabase** y **MongoDB** usando el dataset de comercio electrónico **Olist E-Commerce Dataset** como base para el caso de negocio **Ecommify**.

El objetivo central es analizar cómo se comportan ambos motores de base de datos frente a escenarios de:

- Carga masiva de datos desde archivos CSV.
- Modelamiento relacional y documental.
- Transformación desde staging hacia un modelo entidad-relación.
- Consultas analíticas de negocio.
- Pruebas de concurrencia, escalabilidad y rendimiento.
- Comparación arquitectónica entre un enfoque SQL y un enfoque NoSQL.

---

## Integrantes

- Abdul Mauricio Reyes Parra
- Wilmer Ricardo Castro Delgadillo
- Jorge Rolando Maradey Durán

---

## Vista general de la solución

```mermaid
flowchart LR
    A[Olist E-Commerce Dataset CSV] --> B[PostgreSQL / Supabase]
    A --> C[MongoDB]

    B --> B1[Staging ecommify_stg]
    B1 --> B2[Modelo relacional ecommify]
    B2 --> B3[Consultas SQL analíticas]
    B3 --> B4[Pruebas de rendimiento SQL]

    C --> C1[Colecciones documentales]
    C1 --> C2[Índices MongoDB]
    C2 --> C3[Aggregation Pipelines]
    C3 --> C4[Pruebas de rendimiento NoSQL]

    B4 --> D[Comparación técnica]
    C4 --> D
    D --> E[Conclusiones arquitectónicas]
```

---

## Estructura general del repositorio

```mermaid
flowchart TD
    R[u6]

    R --> A[Documentos principales]
    R --> B[scripts]
    R --> C[test]
    R --> D[informes]

    A --> A1[TrabajoFinal.docx]
    A --> A2[TrabajoFinal.pdf]
    A --> A3[Ecommify_CAP_Tradeoffs_Arquitectura_Datos.docx]
    A --> A4[comparacion.md]
    A --> A5[cuantitativa.md]

    B --> B1[postgresql]
    B --> B2[mongodb]

    B1 --> B11[csv]
    B1 --> B12[scripts SQL]
    B1 --> B13[run_all_psql.sh]
    B1 --> B14[run_all_psql.bat]
    B1 --> B15[README_EJECUCION_CSV.md]

    B2 --> B21[mongodb_local_colab_u6.ipynb]

    C --> C1[performance]
    C1 --> C2[prueba01]
    C2 --> C3[Consultas SQL de carga, dashboards y reportes]

    D --> D1[Informe rendimiento Supabase.docx]
    D --> D2[Informe rendimiento Supabase MongoDB.docx]
```

---

## Flujo técnico del proyecto

```mermaid
sequenceDiagram
    participant CSV as Archivos CSV Olist
    participant STG as PostgreSQL Staging
    participant ER as Modelo Relacional
    participant SQL as Consultas SQL
    participant MONGO as MongoDB
    participant TEST as Pruebas Rendimiento
    participant DOC as Documentación Final

    CSV->>STG: Carga con psql y \copy
    STG->>ER: Limpieza, transformación y normalización
    ER->>SQL: Consultas analíticas base
    SQL->>TEST: Pruebas de carga y dashboards
    CSV->>MONGO: Carga en colecciones documentales
    MONGO->>TEST: Aggregations, índices y mediciones
    TEST->>DOC: Comparación PostgreSQL vs MongoDB
```

---

# Archivos principales

## `TrabajoFinal.docx`

Documento principal editable del trabajo final. Consolida el desarrollo de la actividad, el contexto de Ecommify, la explicación del diseño de datos, las pruebas realizadas, los resultados y las conclusiones generales.

**Objetivo:** servir como documento formal de entrega académica.

---

## `TrabajoFinal.pdf`

Versión en PDF del documento final.

**Objetivo:** entregar una versión no editable y portable del trabajo, lista para revisión o cargue en plataforma académica.

---

## `Ecommify_CAP_Tradeoffs_Arquitectura_Datos.docx`

Documento de análisis arquitectónico sobre decisiones de datos, CAP y trade-offs entre modelos relacionales y documentales.

**Objetivo:** explicar las implicaciones arquitectónicas de seleccionar PostgreSQL o MongoDB para Ecommify, considerando consistencia, disponibilidad, particionamiento, rendimiento y complejidad operativa.

---

## `comparacion.md`

Markdown que compara el rendimiento de **PostgreSQL vs MongoDB**.

Incluye análisis de:

- Concurrencia.
- Escalabilidad.
- Consultas complejas.
- Dashboards.
- Reportes analíticos.
- Diferencias entre SQL y Aggregation Pipelines.

**Objetivo:** documentar de forma técnica y resumida la comparación empírica entre ambos motores.

---

## `cuantitativa.md`

Markdown de análisis cuantitativo y arquitectónico.

Evalúa:

- Expectativas de rendimiento.
- Viabilidad de una solución completamente relacional.
- Viabilidad de una solución completamente NoSQL.
- Fortalezas y limitaciones de cada motor.
- Decisiones tecnológicas para Ecommify.

**Objetivo:** complementar la comparación técnica con una lectura arquitectónica y de negocio.

---

# Carpeta `informes/`

Contiene documentos de soporte relacionados con las pruebas de rendimiento.

```mermaid
flowchart LR
    I[informes]
    I --> A[Informe de pruebas de rendimiento sobre Supabase.docx]
    I --> B[Informe de pruebas de rendimiento sobre Supabase mongodb.docx]

    A --> A1[Resultados PostgreSQL / Supabase]
    B --> B1[Resultados MongoDB]
```

## `informes/Informe de pruebas de rendimiento sobre Supabase.docx`

Informe específico de pruebas sobre PostgreSQL alojado en Supabase.

**Objetivo:** documentar resultados, comportamiento, tiempos de ejecución y observaciones de rendimiento del modelo relacional.

## `informes/Informe de pruebas de rendimiento sobre Supabase mongodb.docx`

Informe específico asociado a pruebas de rendimiento con MongoDB.

**Objetivo:** documentar resultados y comportamiento de consultas documentales, agregaciones y escenarios NoSQL.

---

# Carpeta `scripts/postgresql/`

Contiene todo lo necesario para crear, cargar, transformar, validar y consultar el modelo relacional en PostgreSQL/Supabase.

```mermaid
flowchart TD
    P[scripts/postgresql]
    P --> CSV[csv]
    P --> SQL[scripts]
    P --> SH[run_all_psql.sh]
    P --> BAT[run_all_psql.bat]
    P --> DOC[README_EJECUCION_CSV.md]

    CSV --> CSV1[Dataset Olist]
    SQL --> S0[Crear modelo ER]
    SQL --> S1[Crear staging]
    SQL --> S2[Cargar CSV]
    SQL --> S3[Transformar staging]
    SQL --> S4[Validar modelo]
    SQL --> S5[Consultas analíticas]

    SH --> RUN1[Ejecución automática Mac/Linux]
    BAT --> RUN2[Ejecución automática Windows]
```

---

## `scripts/postgresql/README_EJECUCION_CSV.md`

Guía de ejecución para cargar los CSV en PostgreSQL usando `psql` y `\copy`.

**Objetivo:** explicar cómo ejecutar correctamente los scripts, dónde ubicar los CSV y cómo automatizar la carga.

---

## `scripts/postgresql/run_all_psql.sh`

Script de automatización para Linux/macOS.

**Objetivo:** ejecutar en orden los scripts SQL de PostgreSQL usando una cadena de conexión, por ejemplo:

```bash
sh run_all_psql.sh "postgresql://usuario:password@host:5432/base"
```

---

## `scripts/postgresql/run_all_psql.bat`

Script equivalente para Windows.

**Objetivo:** permitir la ejecución automática del proceso completo desde una terminal Windows.

---

# Carpeta `scripts/postgresql/csv/`

Contiene los archivos fuente del dataset Olist.

```mermaid
flowchart TD
    CSV[csv]
    CSV --> C1[olist_customers_dataset.csv]
    CSV --> C2[olist_geolocation_dataset.csv]
    CSV --> C3[olist_order_items_dataset.csv]
    CSV --> C4[olist_order_payments_dataset.csv]
    CSV --> C5[olist_order_reviews_dataset.csv]
    CSV --> C6[olist_orders_dataset.csv]
    CSV --> C7[olist_products_dataset.csv]
    CSV --> C8[olist_sellers_dataset.csv]
    CSV --> C9[product_category_name_translation.csv]
```

## Archivos CSV y objetivo

| Archivo | Objetivo |
|---|---|
| `olist_customers_dataset.csv` | Contiene información de clientes, ciudad, estado y código postal. |
| `olist_geolocation_dataset.csv` | Contiene coordenadas geográficas por prefijo de código postal. |
| `olist_order_items_dataset.csv` | Contiene los productos incluidos en cada orden, vendedor, precio y flete. |
| `olist_order_payments_dataset.csv` | Contiene los pagos de las órdenes, tipo de pago, cuotas y valor pagado. |
| `olist_order_reviews_dataset.csv` | Contiene reseñas, calificaciones y comentarios asociados a órdenes. |
| `olist_orders_dataset.csv` | Contiene las órdenes, estado y fechas principales del ciclo de compra. |
| `olist_products_dataset.csv` | Contiene productos, categorías y características físicas. |
| `olist_sellers_dataset.csv` | Contiene vendedores, ciudad, estado y código postal. |
| `product_category_name_translation.csv` | Traduce categorías de producto del portugués al inglés. |

---

# Carpeta `scripts/postgresql/scripts/`

Contiene los scripts SQL del flujo relacional.

## Flujo de ejecución recomendado

```mermaid
flowchart TD
    A[00_crear_modelo_er_ecommify.sql]
    B[01_crear_staging_ecommify.sql]
    C[02_00_limpiar_staging_ecommify.sql]
    D[02_01 a 02_09 cargar CSV]
    E[02_cargar_todo_staging_desde_csv_psql.sql]
    F[99_reconteo_staging.sql]
    G[03_transformar_staging_a_modelo_er.sql]
    H[04_validaciones_modelo_er.sql]
    I[05_consultas_analiticas_base.sql]

    A --> B --> C --> D --> F --> G --> H --> I
    E -. alternativa consolidada .-> F
```

## Detalle de scripts SQL

| Script | Objetivo |
|---|---|
| `00_crear_modelo_er_ecommify.sql` | Crea los esquemas `ecommify` y `ecommify_stg`, extensiones y el modelo entidad-relación normalizado. |
| `01_crear_staging_ecommify.sql` | Crea tablas temporales/raw en `ecommify_stg` para recibir los CSV sin restricciones fuertes. |
| `02_00_limpiar_staging_ecommify.sql` | Limpia las tablas staging antes de una nueva carga. |
| `02_01_cargar_product_category_translation_psql.sql` | Carga la traducción de categorías de producto. |
| `02_02_cargar_customers_psql.sql` | Carga clientes en staging. |
| `02_03_cargar_sellers_psql.sql` | Carga vendedores en staging. |
| `02_04_cargar_products_psql.sql` | Carga productos en staging. |
| `02_05_cargar_orders_psql.sql` | Carga órdenes en staging. |
| `02_06_cargar_order_items_psql.sql` | Carga ítems de órdenes en staging. |
| `02_07_cargar_order_payments_psql.sql` | Carga pagos de órdenes en staging. |
| `02_08_cargar_order_reviews_psql.sql` | Carga reseñas de órdenes en staging. |
| `02_09_cargar_geolocation_psql.sql` | Carga geolocalización en staging. Es el archivo más pesado. |
| `02_cargar_todo_staging_desde_csv_psql.sql` | Ejecuta la carga completa de todos los CSV usando `\copy`. |
| `03_transformar_staging_a_modelo_er.sql` | Transforma datos desde staging hacia el modelo relacional final. |
| `04_validaciones_modelo_er.sql` | Valida conteos, llaves, relaciones y consistencia básica del modelo. |
| `05_consultas_analiticas_base.sql` | Ejecuta consultas analíticas base con `EXPLAIN ANALYZE`. |
| `99_reconteo_staging.sql` | Cuenta registros cargados en las tablas staging. |

---

# Carpeta `scripts/mongodb/`

Contiene el laboratorio NoSQL para MongoDB.

## `scripts/mongodb/mongodb_local_colab_u6.ipynb`

Notebook de Google Colab para levantar MongoDB temporalmente, cargar CSV desde Google Drive y ejecutar pruebas.

```mermaid
flowchart TD
    A[Google Colab]
    A --> B[Instalar MongoDB]
    B --> C[Iniciar mongod local]
    C --> D[Conectar con PyMongo]
    D --> E[Montar Google Drive]
    E --> F[Cargar CSV Olist]
    F --> G[Crear colecciones]
    G --> H[Crear índices]
    H --> I[Pruebas de concurrencia]
    H --> J[Pruebas de escalabilidad]
    H --> K[Dashboards y reportes]
    I --> L[Resultados MongoDB]
    J --> L
    K --> L
```

**Objetivo:** ejecutar el equivalente NoSQL de las pruebas realizadas en PostgreSQL, usando colecciones, índices y agregaciones propias de MongoDB.

---

# Carpeta `test/performance/prueba01/`

Contiene consultas SQL diseñadas para probar rendimiento, carga y comportamiento analítico del modelo relacional.

```mermaid
flowchart TD
    T[test/performance/prueba01]
    T --> C1[carga_suave.sql]
    T --> C2[carga_media.sql]
    T --> C3[carga_alta.sql]
    T --> C4[carga_critica.sql]
    T --> D1[dashboard_01_ventas_categoria.sql]
    T --> D2[dashboard_02_ventas_estado_cliente.sql]
    T --> D3[dashboard_03_integral_negocio.sql]
    T --> E1[escalabilidad_ventas_categoria.sql]
    T --> R1[reporte_01_rentabilidad_vendedor.sql]
    T --> R2[reporte_02_experiencia_cliente.sql]
```

## Detalle de pruebas

| Archivo | Objetivo |
|---|---|
| `carga_suave.sql` | Prueba básica de conteo sobre órdenes. Sirve como línea base de baja complejidad. |
| `carga_media.sql` | Consulta ventas por categoría con joins entre ítems, productos y categorías. |
| `carga_alta.sql` | Consulta agregada por estado del cliente y estado de la orden, incluyendo pagos. |
| `carga_critica.sql` | Consulta más exigente por vendedor, ciudad, estado, órdenes, ítems, productos y fletes. |
| `dashboard_01_ventas_categoria.sql` | Dashboard de ventas por categoría, pedidos, unidades, productos, flete y total. |
| `dashboard_02_ventas_estado_cliente.sql` | Dashboard de ventas por estado del cliente, clientes únicos, pagos y ticket promedio. |
| `dashboard_03_integral_negocio.sql` | Dashboard integral con clientes, vendedores, categorías, pagos y reviews. |
| `escalabilidad_ventas_categoria.sql` | Prueba de escalabilidad sobre tabla de ítems escalada para medir crecimiento de carga. |
| `reporte_01_rentabilidad_vendedor.sql` | Reporte de rentabilidad por vendedor, pedidos, ítems, productos, fletes y facturación. |
| `reporte_02_experiencia_cliente.sql` | Reporte de experiencia de cliente con calificación promedio, reviews y pagos. |

---

# Arquitectura de datos PostgreSQL

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : realiza
    ORDERS ||--o{ ORDER_ITEMS : contiene
    ORDERS ||--o{ ORDER_PAYMENTS : paga_con
    ORDERS ||--o{ ORDER_REVIEWS : recibe
    PRODUCTS ||--o{ ORDER_ITEMS : vendido_en
    SELLERS ||--o{ ORDER_ITEMS : vende
    PRODUCT_CATEGORIES ||--o{ PRODUCTS : clasifica
    GEOLOCATIONS ||--o{ CUSTOMERS : referencia_zip
    GEOLOCATIONS ||--o{ SELLERS : referencia_zip

    CUSTOMERS {
        string customer_id PK
        string customer_unique_id
        string customer_city
        string customer_state
    }

    ORDERS {
        string order_id PK
        string customer_id FK
        string order_status
        timestamp order_purchase_timestamp
    }

    ORDER_ITEMS {
        string order_id FK
        int order_item_id
        string product_id FK
        string seller_id FK
        decimal price
        decimal freight_value
    }

    PRODUCTS {
        string product_id PK
        string product_category_name FK
    }

    SELLERS {
        string seller_id PK
        string seller_city
        string seller_state
    }

    ORDER_PAYMENTS {
        string order_id FK
        string payment_type
        decimal payment_value
    }

    ORDER_REVIEWS {
        string review_id PK
        string order_id FK
        int review_score
    }

    PRODUCT_CATEGORIES {
        string product_category_name PK
        string product_category_name_english
    }
```

---

# Arquitectura MongoDB

```mermaid
flowchart LR
    A[CSV Olist] --> B[Python / Pandas]
    B --> C[PyMongo]
    C --> D[(MongoDB local Colab)]

    D --> E[customers]
    D --> F[orders]
    D --> G[order_items]
    D --> H[products]
    D --> I[sellers]
    D --> J[payments]
    D --> K[reviews]
    D --> L[geolocation]
    D --> M[category_translation]

    E --> N[Aggregation Pipelines]
    F --> N
    G --> N
    H --> N
    I --> N
    J --> N
    K --> N
    N --> O[Dashboards / Reportes]
```

---

# Cómo ejecutar la parte PostgreSQL

## 1. Ubicarse en la carpeta PostgreSQL

```bash
cd scripts/postgresql
```

## 2. Verificar que existan los CSV

```bash
ls csv
```

Deben estar presentes los archivos del dataset Olist.

## 3. Ejecutar en macOS/Linux

```bash
sh run_all_psql.sh "postgresql://usuario:password@host:5432/base"
```

## 4. Ejecutar en Windows

```bat
run_all_psql.bat "postgresql://usuario:password@host:5432/base"
```

## 5. Validar carga

Después de ejecutar la carga, revisar:

```sql
SELECT * FROM ecommify.orders LIMIT 10;
```

También se pueden ejecutar:

```sql
\i scripts/04_validaciones_modelo_er.sql
\i scripts/05_consultas_analiticas_base.sql
```

---

# Cómo ejecutar la parte MongoDB

## 1. Abrir el notebook

Archivo:

```text
scripts/mongodb/mongodb_local_colab_u6.ipynb
```

## 2. Ejecutar las celdas en orden

El notebook realiza las siguientes actividades:

1. Instala MongoDB en Google Colab.
2. Inicia un servicio `mongod` local temporal.
3. Conecta usando `PyMongo`.
4. Monta Google Drive.
5. Carga los CSV.
6. Crea colecciones.
7. Crea índices.
8. Ejecuta pruebas de concurrencia.
9. Ejecuta pruebas de escalabilidad.
10. Ejecuta dashboards y reportes.

## 3. Tener en cuenta

La base MongoDB es temporal. Si se reinicia el runtime de Colab, se debe ejecutar nuevamente todo el notebook.

---

# Archivos no funcionales o de sistema

El ZIP contiene archivos como:

```text
.DS_Store
__MACOSX/
```

Estos archivos son generados automáticamente por macOS y no hacen parte funcional del proyecto. Pueden ignorarse o eliminarse sin afectar la ejecución.

---

# Resumen ejecutivo

```mermaid
mindmap
  root((Ecommify Unidad 6))
    PostgreSQL
      Modelo relacional
      Staging
      Normalización
      SQL analítico
      Supabase
    MongoDB
      Modelo documental
      Colecciones
      Índices
      Aggregation Pipeline
      Google Colab
    Pruebas
      Concurrencia
      Escalabilidad
      Carga suave
      Carga media
      Carga alta
      Carga crítica
      Dashboards
      Reportes
    Documentación
      Trabajo final
      Comparación técnica
      Análisis cuantitativo
      CAP y trade-offs
      Informes de rendimiento
```

---

# Conclusión

Este repositorio demuestra un proceso completo de evaluación de arquitectura de datos para Ecommify, comparando un motor relacional como PostgreSQL/Supabase contra un motor documental como MongoDB.

PostgreSQL se utiliza para validar un enfoque estructurado, normalizado, consistente y robusto para consultas relacionales complejas. MongoDB se utiliza para evaluar flexibilidad documental, agregaciones y comportamiento NoSQL ante escenarios analíticos. Las pruebas de rendimiento permiten comparar ambos enfoques con base en datos, consultas y escenarios equivalentes.
