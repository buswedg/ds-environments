# Data Science Environments

A modular collection of Dockerized Jupyter Spark and Miniconda data-science environments with optional SSH container access. Each environment is self-contained with its own `Dockerfile`, `docker-compose.yml`, dependency manifest, and `.env.dist` template.

---

## Environment Catalog

| Environment | Base Image | Ports | Access | Dependencies |
| :--- | :--- | :--- | :---: | :--- |
| **[all-spark-notebook](environments/all-spark-notebook)** | `jupyter/all-spark-notebook:latest` | `8888`, `4040` | Jupyter + Spark UI | `requirements.txt` |
| **[all-spark-notebook-ssh](environments/all-spark-notebook-ssh)** | `jupyter/all-spark-notebook:latest` | `8888`, `4040`, `2299` | Jupyter + Spark UI + SSH | `requirements.txt` |
| **[miniconda3](environments/miniconda3)** | `continuumio/miniconda3:latest` | `8888` | JupyterLab | `docker/environment.yml`, `requirements.txt` |
| **[miniconda3-ssh](environments/miniconda3-ssh)** | `continuumio/miniconda3:latest` | `8888`, `2299` | JupyterLab + SSH (`bridge` or `macvlan`) | `docker/environment.yml`, `requirements.txt` |

---

## Architecture & Conventions

Each environment follows a self-contained directory layout:

```text
ds-environments/
├── environments/
│   ├── <environment-name>/
│   │   ├── docker/
│   │   │   ├── Dockerfile            # Image build definition
│   │   │   └── environment.yml       # Conda dependencies (Miniconda images)
│   │   ├── docker-compose.yml        # Container orchestration definition
│   │   ├── .env.dist                 # Tracked Compose variable template
│   │   ├── environment.env           # Non-secret container runtime env
│   │   └── requirements.txt          # Extra pip packages
```

### Configuration Lifecycle (`.env.dist`)
- Compose variables (`WORKING_PATH`, `PASSW` for SSH-enabled images) are distributed as `.env.dist` templates.
- Copy `.env.dist` to `.env` inside the target environment directory and set your own password/working path before launching:
  ```bash
  cp .env.dist .env
  ```
- Active `.env` files and local `working/` directories are gitignored.

---

## Quick Start & Usage Guide

```bash
cd environments/miniconda3
cp .env.dist .env
# Edit .env to set WORKING_PATH (and PASSW for *-ssh environments)
docker compose up -d --build
```

- **JupyterLab / Notebook:** `http://localhost:8888`
- **Spark Web UI** (`all-spark-notebook*`): `http://localhost:4040`
- **SSH** (`*-ssh` variants): `ssh -p 2299 root@localhost`
