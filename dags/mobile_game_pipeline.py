from datetime import timedelta

import pendulum

from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator


# Project paths
PROJECT_DIR = "/home/argyrios/Projects/ML_portfolio/mobilegamedata-engineering-pipeline"

DB_ENV_BIN = "/home/argyrios/miniconda3/envs/db/bin"

PYTHON = f"{DB_ENV_BIN}/python"
DBT = f"{DB_ENV_BIN}/dbt"


# Define the pipeline
with DAG(
    dag_id="mobile_game_pipeline",
    description="Mobile game data ingestion and transformation pipeline",
    start_date=pendulum.datetime(2026, 11, 25, tz="Europe/Athens"),
    schedule=None,
    catchup=False,
    default_args={
        "retries": 1,
        "retry_delay": timedelta(minutes=5),
    },
    tags=["mobile-game", "duckdb", "dbt"],
) as dag:

    # Task 1: Load CSV files into DuckDB
    load_data = BashOperator(
        task_id="load_data",
        bash_command=f"{PYTHON} {PROJECT_DIR}/scripts/load_data.py",
        cwd=PROJECT_DIR,
    )




    # Task 2: Run dbt transformations
    dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command=f"cd {PROJECT_DIR}/dbt_project && {DBT} run",
    )

    # Task 3: Run dbt tests
    dbt_test = BashOperator(
        task_id="dbt_test",
        bash_command=f"cd {PROJECT_DIR}/dbt_project && {DBT} test",
    )

    # Define execution order
    load_data >> dbt_run >> dbt_test
