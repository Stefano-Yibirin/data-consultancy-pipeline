# Data Consultancy Pipeline

**Stefano Yibirin Cervi** · Data Strategy & Business Intelligence
MSc Data Science & Business Analytics — Politecnico di Milano
📧 syibirin.data.solutions@gmail.com

---

## Descripción

Plantilla reutilizable de pipeline de datos end-to-end para clientes PYME. Cubre el stack completo desde la ingesta hasta dashboards ejecutivos, siguiendo una arquitectura medallion.

## Stack Tecnológico

- Ingesta: Python, pandas, google-cloud-bigquery
- Almacenamiento: Google BigQuery
- Modelado: SQL, Star Schema, SCD Type 2
- BI: Looker Studio / Power BI
- Orquestación: Cloud Scheduler + Cloud Functions
- ML (opcional): Scikit-learn, BigQuery ML

## Estructura del Proyecto

- ingestion/ — Notebook Python para ingesta de datos
- modeling/ — Scripts SQL para Star Schema
- analytics/ — Vistas SQL para consumo en BI
- orchestration/ — Configuración de Cloud Scheduler
- docs/ — Documentación de arquitectura

## Caso de Estudio: Olist E-Commerce

Proyecto piloto construido sobre el dataset público de Olist (e-commerce brasileño, 100k órdenes, 1.5M filas). Demuestra el pipeline completo end-to-end.

Resultados:
- 9 tablas crudas ingestadas en BigQuery
- Star Schema: 4 dimensiones + 1 tabla de hechos (117k filas)
- SCD Type 2 implementado via Stored Procedure en BigQuery
- Dashboard ejecutivo en vivo en Looker Studio
- KPIs: $14.2M revenue, 98k órdenes, $144 ticket promedio

## Configuración

1. Crear proyecto en GCP y habilitar BigQuery API
2. Crear Service Account y descargar credenciales JSON
3. Configurar GOOGLE_APPLICATION_CREDENTIALS con la ruta al JSON
4. pip install google-cloud-bigquery pandas pyarrow
5. Correr notebook de ingesta, luego SQLs de modeling, luego analytics

---
Construido con estándares europeos de calidad adaptados al mercado latinoamericano