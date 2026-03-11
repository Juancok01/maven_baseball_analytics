# ⚾ Maven Baseball Analytics - End-to-End Data Pipeline

## 📖 Resumen del Proyecto

Este proyecto es una arquitectura de datos analítica diseñada para procesar y optimizar información histórica de jugadores de béisbol y sus salarios. El objetivo principal es transformar datos crudos en modelos listos para el negocio, aplicando las mejores prácticas de **Analytics Engineering**.

## 🏗️ Arquitectura y Tecnologías

- **Data Warehouse:** Google BigQuery
- **Transformación:** SQL (CTEs, Window Functions)
- **Optimización:** Particionamiento nativo de BigQuery
- **Control de Versiones:** Git & GitHub
- **Estructura:** Inspirada en el estándar de dbt (Data Build Tool) con capas `staging` y `marts`.

## ⚙️ Modelado de Datos

El proyecto divide las transformaciones en dos capas lógicas:

1. **Staging (`models/staging`):** Vistas materializadas que limpian y estandarizan los datos crudos desde la fuente original.
   - `stg_jugadores.sql`
   - `stg_salarios.sql`
2. **Marts (`models/marts`):** Tablas de negocio optimizadas para el consumo en herramientas de BI (Looker Studio / Google Sheets).
   - `marts_evolucion_salarial.sql`: Calcula el aumento salarial año tras año usando funciones de ventana (`LAG`) y está **particionada por el año de la temporada** para reducir drásticamente los costos de consulta.

## 🚀 Próximos Pasos (Fase de Negocio)

- [ ] Integración mediante Google Connected Sheets para análisis ad-hoc por parte del equipo de negocio.
- [ ] Implementación de pruebas de calidad de datos (Aserciones en SQL).
