# orders-medallion-cdc-databricks
End-to-end Medallion Architecture (Bronze/Silver/Gold) data pipeline built on Databricks using Delta Lake, Spark SQL, and PySpark. Implements raw ingestion, deduplication, null/quarantine handling, CDC via MERGE INTO, analytics aggregations, and Delta optimization (OPTIMIZE, ZORDER, Time Travel).


# Orders Medallion & CDC Pipeline (Databricks + Delta Lake)

An end-to-end **SQL-first** Data Engineering pipeline built on **Databricks** and **Delta Lake** implementing the **Medallion Architecture (Bronze / Silver / Gold)** with **Change Data Capture (CDC)**, data quality handling, and query optimization.

## Architecture

```text
Raw CSV (Day 1 Full Load & Day 2 CDC)
          │
          ▼
  ┌───────────────┐
  │  Bronze Layer │  Raw ingestion as-is + metadata (_ingested_at, _source_file)
  └───────┬───────┘
          │
          ▼
  ┌───────────────┐
  │  Silver Layer │  Deduplication (ROW_NUMBER), Null Handling, Quarantine Table,
  │               │  CDC Upsert using Delta MERGE INTO
  └───────┬───────┘
          │
          ▼
  ┌───────────────┐
  │   Gold Layer  │  Business-ready Daily Revenue & DoD Growth (LAG) KPIs
  └───────────────┘
