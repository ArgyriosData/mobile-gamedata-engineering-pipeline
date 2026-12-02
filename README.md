# Mobile Game Data Engineering Pipeline

A data engineering project built with **Python, DuckDB, dbt and Apache Airflow** to ingest, transform, test and orchestrate mobile game data.

## 1. Project structure

```text
mobile-gamedata-engineering-pipeline/
├── dags/
├── data/
├── scripts/
├── database/
└── dbt_project/
```

## 2. Data ingestion

The project uses four CSV files:

- `players.csv`
- `activity.csv`
- `events.csv`
- `purchases.csv`

Place these files inside the `data/` directory.

The `scripts/` directory contains `load_data.py`, which loads the CSV files into a DuckDB database.

Run from the project root:

```bash
python scripts/load_data.py
```

**Data ingestion** is the process of importing data from external sources (in this case, CSV files) into a database so that it can be queried and processed.

## 3. dbt setup and transformations

Initialise the dbt project from the project root:

```bash
dbt init dbt_project
```

The dbt project contains two main model directories:

- `staging/` – staging models that prepare and standardise the source data.
- `marts/` – analytical models that produce the final metrics and aggregations.

Each directory contains SQL models and a `schema.yml` file defining model descriptions and data quality tests.

Update `dbt_project.yml` with the appropriate project name and model configuration.

Configure the DuckDB connection in your dbt profile (`profiles.yml`), pointing to the project's database.

## 4. Run and test dbt

From inside the `dbt_project/` directory, check the configuration:

```bash
dbt debug
```

Run the transformations:

```bash
dbt run
```

Execute the data quality tests:

```bash
dbt test
```

Generate and serve the dbt documentation:

```bash
dbt docs generate
dbt docs serve
```

## 5. Verify the DuckDB database

The following Python snippet lists the tables and views created in DuckDB.

Run it from inside `dbt_project/`:

```bash
python - <<'PY'
import duckdb

con = duckdb.connect("../database/mobile_game.duckdb", read_only=True)

result = con.execute("""
    SELECT table_name, table_type
    FROM information_schema.tables
    WHERE table_schema = 'main'
    ORDER BY table_type, table_name
""").fetchdf()

print(result.to_string(index=False))

con.close()
PY
```

## 6. Airflow orchestration

The `dags/` directory contains `mobile_game_pipeline.py`.

The DAG orchestrates three sequential tasks:

```text
load_data → dbt_run → dbt_test
```

- `load_data`: executes the Python ingestion script.
- `dbt_run`: executes the dbt transformations.
- `dbt_test`: runs the dbt data quality tests.

The DAG uses the Python and dbt executables from the configured dbt environment.

Start Airflow:

```bash
airflow standalone
```

Open the Airflow web interface:

```text
http://localhost:8080
```

Trigger `mobile_game_pipeline` manually through the Airflow UI.

## 7. Pipeline execution

The expected execution order is:

1. Load CSV data into DuckDB.
2. Execute dbt staging and mart transformations.
3. Run dbt data quality tests.

The pipeline was successfully executed through Airflow, with all three tasks completing successfully.
