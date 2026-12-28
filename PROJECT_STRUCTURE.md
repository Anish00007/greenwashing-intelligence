# Greenwashing Intelligence Platform
## Project Structure and Developer Guide

### 1. Project Overview

The Greenwashing Intelligence Platform is a data-driven application designed to investigate potential gaps between banks' public sustainability commitments and their fossil fuel financing activities.

The platform brings together:

- **Web Scraping:** Collect sustainability reports and public information.
- **Data Engineering:** Ingest, clean, validate, transform, and store financial and sustainability data.
- **NLP:** Extract and classify sustainability-related claims.
- **RAG:** Retrieve relevant evidence from reports and documents.
- **Agentic AI:** Coordinate research, document analysis, financing analysis, and report generation.
- **Analytics:** Calculate transparent financing metrics and a Greenwashing Index.
- **Application:** Present findings through an API and interactive dashboard.
- **CI/CD and Cloud:** Automate testing, building, deployment, and monitoring.

This document explains the repository structure so that new developers can understand where code belongs and how to contribute.

---

### 2. High-Level Architecture

The project follows a modular architecture. Each module has a defined responsibility and communicates with other modules through controlled interfaces.

```text
                 DATA SOURCES
                      |
          +-----------+-----------+
          |                       |
    BOCC Dataset           Companies House
          |                       |
          +-----------+-----------+
                      |
              DATA INGESTION
          (Scraping / API / PDFs)
                      |
              DATA ENGINEERING
          (Cleaning / Validation)
                      |
              DATA STORAGE
          (Bronze / Silver / Gold)
                      |
          +-----------+-----------+
          |                       |
         NLP                     ANALYTICS
  (Claim Extraction)       (Financing Metrics)
          |                       |
          +-----------+-----------+
                      |
                 RAG LAYER
          (Evidence Retrieval)
                      |
               AGENTIC AI
          (Research and Analysis)
                      |
              BACKEND API
                  |
              FRONTEND
                  |
             USER / ANALYST
```

CI/CD, testing, security, monitoring, and infrastructure support the application throughout its lifecycle.

---

### 3. Repository Structure

```text
greenwashing-intelligence/
│
├── .github/
├── src/
├── frontend/
├── tests/
├── data/
├── configs/
├── infrastructure/
├── docker/
├── scripts/
├── docs/
│
├── .env.example
├── .gitignore
├── .dockerignore
├── .pre-commit-config.yaml
├── .python-version
├── Dockerfile
├── compose.yaml
├── Makefile
├── pyproject.toml
├── uv.lock
│
├── README.md
├── CHANGELOG.md
├── CONTRIBUTING.md
├── LICENSE
└── SECURITY.md
```

The following sections describe the purpose of each directory and important files.

---

### 4. Main Application: `src/`

**Purpose:** Contains the core Python application and business logic.

All reusable application code should live inside this directory rather than being scattered across notebooks, scripts, or frontend files.

```text
src/greenwashing/
│
├── config/
├── ingestion/
├── data_engineering/
├── nlp/
├── rag/
├── agents/
├── analytics/
├── database/
├── api/
└── monitoring/
```

#### 4.1 `config/`

**Purpose:** Centralises application configuration.

| File | Responsibility |
|---|---|
| `settings.py` | Loads application settings and environment variables. |
| `logging_config.py` | Defines logging format, levels, and output destinations. |
| `constants.py` | Stores reusable constants and application-wide values. |

Configuration should be separated from application logic. Sensitive credentials must be supplied through environment variables or a secrets manager, never committed to Git.

#### 4.2 `ingestion/`

**Purpose:** Collects raw information from external sources.

| File | Responsibility |
|---|---|
| `scraper.py` | Scrapes public websites and sustainability pages. |
| `companies_house.py` | Retrieves company information and filings using the Companies House API. |
| `bocc_loader.py` | Downloads and loads Banking on Climate Chaos datasets. |
| `pdf_extractor.py` | Extracts text and metadata from PDF reports. |
| `source_registry.py` | Maintains information about source URLs, document dates, and provenance. |

**Example workflow:** Retrieve a bank's sustainability report, extract its text, and preserve the original source information.

#### 4.3 `data_engineering/`

**Purpose:** Converts raw information into reliable, structured datasets.

| File | Responsibility |
|---|---|
| `ingestion_pipeline.py` | Coordinates the data ingestion process. |
| `cleaning.py` | Handles missing values, duplicates, and inconsistent records. |
| `transformation.py` | Applies business rules and transforms raw datasets. |
| `standardisation.py` | Standardises bank names, currencies, dates, and other fields. |
| `data_quality.py` | Checks completeness, consistency, and data quality. |
| `data_validation.py` | Validates records against expected rules and constraints. |
| `schema.py` | Defines expected data structures and schemas. |
| `lineage.py` | Tracks where data originated and how it was transformed. |

**Example workflow:** Convert raw fossil fuel financing records into a standardised dataset suitable for analysis.

#### 4.4 `nlp/`

**Purpose:** Processes sustainability reports and identifies environmental claims.

| File | Responsibility |
|---|---|
| `preprocessing.py` | Cleans and prepares extracted text. |
| `claim_extraction.py` | Identifies sustainability-related statements. |
| `classification.py` | Categorises claims, such as net-zero, carbon neutrality, and renewable energy commitments. |
| `entity_extraction.py` | Identifies banks, companies, dates, and other named entities. |
| `evaluation.py` | Evaluates extraction and classification performance. |

**Example workflow:** Identify and classify a bank's published net-zero commitments from its sustainability report.

#### 4.5 `rag/`

**Purpose:** Provides evidence-based document retrieval and question answering.

| File | Responsibility |
|---|---|
| `document_loader.py` | Loads reports and documents for retrieval. |
| `chunking.py` | Splits documents into manageable text segments. |
| `embeddings.py` | Converts text segments into vector representations. |
| `vector_store.py` | Stores and manages document embeddings. |
| `retriever.py` | Retrieves relevant document segments. |
| `reranker.py` | Reorders retrieved results by relevance. |
| `generator.py` | Generates answers using retrieved evidence. |
| `citations.py` | Connects generated answers to their supporting sources. |
| `evaluation.py` | Evaluates retrieval and answer quality. |

**Example workflow:** Answer "What net-zero commitment did this bank publish?" using relevant passages from its sustainability reports.

#### 4.6 `agents/`

**Purpose:** Coordinates multi-step AI investigations using an agent workflow.

| File | Responsibility |
|---|---|
| `graph.py` | Defines the overall agent workflow and connections. |
| `state.py` | Defines information shared between agents. |
| `supervisor.py` | Determines which agent or task should run next. |
| `research_agent.py` | Investigates banks and gathers relevant information. |
| `document_agent.py` | Analyses sustainability reports and supporting documents. |
| `financing_agent.py` | Retrieves and analyses financing information. |
| `analysis_agent.py` | Combines evidence and analytical findings. |
| `reporting_agent.py` | Prepares structured investigation reports. |
| `guardrails.py` | Applies tool restrictions, validation, and safety checks. |

**`agents/tools/`**

Contains reusable tools that agents can call.

| File | Responsibility |
|---|---|
| `web_search.py` | Searches approved public sources. |
| `document_search.py` | Searches the document and RAG knowledge base. |
| `financing_query.py` | Retrieves financing records from the database. |
| `data_analysis.py` | Performs controlled analytical operations. |

Agents should not independently invent financial figures or determine the Greenwashing Index. They should use verified data, documented calculations, and traceable evidence.

#### 4.7 `analytics/`

**Purpose:** Contains deterministic business calculations and reporting logic.

| File | Responsibility |
|---|---|
| `financing_metrics.py` | Calculates financing totals and trends. |
| `greenwashing_index.py` | Calculates the Greenwashing Index using a documented scoring methodology. |
| `bank_comparison.py` | Compares financing activities across banks. |
| `report_generator.py` | Generates structured analytical reports. |

This module is particularly important because the Greenwashing Index should be transparent, reproducible, and supported by measurable evidence.

#### 4.8 `database/`

**Purpose:** Manages database connectivity, data models, and database operations.

| File / Folder | Responsibility |
|---|---|
| `connection.py` | Creates and manages database connections. |
| `models.py` | Defines database tables and ORM models. |
| `repositories.py` | Provides reusable database access operations. |
| `migrations/` | Stores database schema migration files. |

Database migrations should be managed using a migration tool such as Alembic.

#### 4.9 `api/`

**Purpose:** Exposes application functionality through REST APIs.

| File / Folder | Responsibility |
|---|---|
| `main.py` | Creates and configures the FastAPI application. |
| `dependencies.py` | Defines shared API dependencies. |
| `middleware.py` | Handles cross-cutting API behaviour. |
| `schemas/` | Defines request and response structures. |
| `routes/banks.py` | Provides bank-related endpoints. |
| `routes/reports.py` | Provides report-related endpoints. |
| `routes/financing.py` | Provides financing data endpoints. |
| `routes/rag.py` | Provides document retrieval and question-answering endpoints. |
| `routes/agents.py` | Provides agent investigation endpoints. |

The API acts as the communication layer between the backend services and frontend.

#### 4.10 `monitoring/`

**Purpose:** Tracks application health, performance, and operational activity.

| File | Responsibility |
|---|---|
| `metrics.py` | Collects application and processing metrics. |
| `tracing.py` | Tracks requests and execution flows. |
| `health.py` | Provides application health checks. |
| `audit.py` | Records important application and agent activities. |

---

### 5. Frontend: `frontend/`

**Purpose:** Contains the user-facing dashboard.

The initial interface will use Streamlit to provide an interactive way to explore banks, financing activities, sustainability claims, and investigation results.

```text
frontend/
│
├── app.py
├── pages/
│   ├── 01_overview.py
│   ├── 02_bank_analysis.py
│   ├── 03_financing_analysis.py
│   ├── 04_sustainability_claims.py
│   ├── 05_ai_investigator.py
│   └── 06_evidence_library.py
│
└── components/
    ├── charts.py
    ├── tables.py
    └── filters.py
```

| File | Responsibility |
|---|---|
| `app.py` | Main Streamlit application entry point. |
| `01_overview.py` | Displays platform overview and key metrics. |
| `02_bank_analysis.py` | Displays individual bank analysis. |
| `03_financing_analysis.py` | Visualises fossil fuel financing trends. |
| `04_sustainability_claims.py` | Displays extracted sustainability claims. |
| `05_ai_investigator.py` | Provides an interface for AI-assisted investigations. |
| `06_evidence_library.py` | Displays source documents and supporting evidence. |
| `charts.py` | Contains reusable chart components. |
| `tables.py` | Contains reusable table components. |
| `filters.py` | Contains common dashboard filters. |

The frontend should communicate with backend services through APIs rather than implementing core business calculations itself.

---

### 6. Automated Testing: `tests/`

**Purpose:** Ensures that application components work correctly and changes do not introduce regressions.

```text
tests/
│
├── conftest.py
├── unit/
├── integration/
├── data_quality/
├── evaluation/
└── e2e/
```

| Folder / File | Responsibility |
|---|---|
| `conftest.py` | Defines shared Pytest fixtures and test configuration. |
| `unit/` | Tests individual functions and modules. |
| `integration/` | Tests interactions between application components. |
| `data_quality/` | Tests data completeness, accuracy, and consistency. |
| `evaluation/` | Evaluates NLP, RAG, and agent performance. |
| `e2e/` | Tests complete application workflows. |

Examples:

- `test_scraper.py`: Checks scraping and extraction behaviour.
- `test_cleaning.py`: Checks data cleaning functions.
- `test_nlp.py`: Checks claim extraction and classification.
- `test_rag.py`: Checks document retrieval.
- `test_analytics.py`: Checks financing calculations and index logic.
- `test_api.py`: Checks API endpoints.

Tests should run automatically through GitHub Actions whenever changes are pushed or a pull request is created.

---

### 7. Data Storage: `data/`

**Purpose:** Organises datasets according to their processing stage.

```text
data/
│
├── bronze/
├── silver/
├── gold/
├── external/
└── README.md
```

| Folder | Purpose | Example |
|---|---|---|
| `bronze/` | Stores raw data collected from external sources. | Original BOCC files and downloaded reports. |
| `silver/` | Stores cleaned and standardised data. | Clean financing records and extracted claims. |
| `gold/` | Stores business-ready datasets. | Bank financing summaries and index metrics. |
| `external/` | Stores approved external reference datasets. | Currency conversion reference data. |

**Data processing flow:**

```text
External Sources
      |
      v
   BRONZE
   Raw Data
      |
      v
   SILVER
 Cleaned Data
      |
      v
    GOLD
 Analytical Data
      |
      v
 Dashboard / API / AI
```

Raw data should remain unchanged wherever practical so that transformations can be reproduced.

Large datasets, sensitive files, and local generated artefacts should not be committed to Git unless explicitly approved. Document the data storage and access requirements separately.

---

### 8. Application Configuration: `configs/`

**Purpose:** Maintains environment-specific configuration.

```text
configs/
│
├── base.yaml
├── dev.yaml
├── staging.yaml
└── prod.yaml
```

| File | Responsibility |
|---|---|
| `base.yaml` | Defines common application configuration. |
| `dev.yaml` | Defines local development settings. |
| `staging.yaml` | Defines staging environment settings. |
| `prod.yaml` | Defines production environment settings. |

The application should load the appropriate configuration based on its execution environment.

Example:

- Development: Local PostgreSQL and ChromaDB.
- Staging: Azure-hosted test services.
- Production: Managed database, secure storage, and production AI services.

**Important:** Configuration files may contain non-sensitive settings, but passwords, API keys, and access tokens must never be stored in them or committed to Git.

---

### 9. Infrastructure as Code: `infrastructure/`

**Purpose:** Defines and manages cloud infrastructure using code.

The project uses Terraform as the primary Infrastructure as Code (IaC) tool.

```text
infrastructure/
└── terraform/
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    ├── providers.tf
    └── environments/
        ├── dev.tfvars
        ├── staging.tfvars
        └── prod.tfvars
```

| File / Folder | Responsibility |
|---|---|
| `main.tf` | Defines the infrastructure resources. |
| `variables.tf` | Declares configurable infrastructure variables. |
| `outputs.tf` | Defines resource outputs. |
| `providers.tf` | Configures cloud providers. |
| `environments/` | Contains environment-specific variable files. |

The long-term target is Microsoft Azure.

Potential resources include:

- Azure Container Registry (ACR)
- Azure Container Apps
- Azure Blob Storage
- Azure Database for PostgreSQL
- Azure Key Vault
- Azure Application Insights
- Azure AI Search

Terraform state files and files containing sensitive values must not be committed to Git.

---

### 10. Docker: `docker/`

**Purpose:** Defines container images for individual application services.

```text
docker/
│
├── Dockerfile.api
├── Dockerfile.frontend
└── Dockerfile.worker
```

| File | Responsibility |
|---|---|
| `Dockerfile.api` | Builds the FastAPI backend image. |
| `Dockerfile.frontend` | Builds the Streamlit frontend image. |
| `Dockerfile.worker` | Builds the background processing worker image. |

The project separates services so that each can be built, deployed, and scaled independently.

The root `Dockerfile` provides the default application image build, while `compose.yaml` coordinates the local multi-container environment.

---

### 11. Utility Scripts: `scripts/`

**Purpose:** Contains executable scripts for common operational and development tasks.

These scripts are entry points for running application workflows from the terminal.

| Script | Purpose |
|---|---|
| `download_data.py` | Downloads approved source datasets, such as BOCC data. |
| `run_ingestion.py` | Starts the data ingestion workflow. |
| `build_vector_index.py` | Processes documents, creates embeddings, and builds the vector index. |
| `run_evaluation.py` | Runs evaluation workflows for data, NLP, RAG, or agents. |
| `health_check.py` | Checks whether required application services are responding. |

**Example usage:**

```bash
# Download source datasets
uv run python scripts/download_data.py

# Execute data ingestion
uv run python scripts/run_ingestion.py

# Build the document vector index
uv run python scripts/build_vector_index.py

# Run evaluation
uv run python scripts/run_evaluation.py

# Check application health
uv run python scripts/health_check.py
```

The exact command-line arguments for each script should be documented when the script is implemented.

Reusable business logic should remain inside `src/greenwashing/`. Scripts should call those reusable functions rather than duplicating the logic.

---

### 12. Documentation: `docs/`

**Purpose:** Maintains technical documentation, architecture decisions, development instructions, and governance information.

```text
docs/
│
├── architecture/
├── development/
├── deployment/
└── governance/
```

| Folder | Purpose |
|---|---|
| `architecture/` | Explains system design, data flow, RAG, and agent architecture. |
| `development/` | Provides setup instructions, coding standards, and testing guidance. |
| `deployment/` | Explains Docker, GitHub Actions, and Azure deployment. |
| `governance/` | Documents data sources, data definitions, scoring methodology, and AI risk controls. |

Important documents:

- `system_architecture.md`: Overall application architecture.
- `data_architecture.md`: Data ingestion and processing architecture.
- `rag_architecture.md`: Document retrieval architecture.
- `agent_architecture.md`: Agent workflow and responsibilities.
- `setup.md`: Instructions for setting up the development environment.
- `testing.md`: Testing procedures.
- `github_actions.md`: CI/CD workflow documentation.
- `scoring_methodology.md`: Greenwashing Index calculation methodology.
- `data_dictionary.md`: Definitions of dataset columns and fields.
- `ai_risk_management.md`: AI limitations, guardrails, and evidence requirements.

---

### 13. CI/CD and GitHub: `.github/`

**Purpose:** Automates code quality checks, testing, security checks, image building, and deployment.

```text
.github/
│
├── workflows/
│   ├── ci.yml
│   ├── security.yml
│   ├── docker-build.yml
│   ├── deploy-dev.yml
│   ├── deploy-staging.yml
│   ├── deploy-prod.yml
│   └── release.yml
│
├── ISSUE_TEMPLATE/
├── PULL_REQUEST_TEMPLATE.md
└── dependabot.yml
```

| File | Responsibility |
|---|---|
| `ci.yml` | Runs linting and automated tests. |
| `security.yml` | Runs dependency and security checks. |
| `docker-build.yml` | Builds and validates Docker images. |
| `deploy-dev.yml` | Deploys the application to development. |
| `deploy-staging.yml` | Deploys and validates the staging release. |
| `deploy-prod.yml` | Handles approved production deployment. |
| `release.yml` | Automates release creation and versioning. |
| `dependabot.yml` | Helps identify and update outdated dependencies. |
| `PULL_REQUEST_TEMPLATE.md` | Standardises pull request descriptions. |

**Typical CI/CD flow:**

```text
Developer Changes Code
         |
         v
     Git Commit
         |
         v
    Pull Request
         |
         v
   GitHub Actions
         |
    +----+----+
    |         |
  Linting   Testing
    |         |
    +----+----+
         |
         v
   Build Docker Image
         |
         v
    Deploy to Dev
         |
         v
      Staging
         |
    Approval Gate
         |
         v
    Production
```

Production deployment should use the same tested image that passed the earlier deployment stages.

---

### 14. Root-Level Configuration and Documentation Files

These files manage the project as a whole.

| File | Purpose |
|---|---|
| `README.md` | Main project introduction, installation, and usage guide. |
| `pyproject.toml` | Defines project metadata, dependencies, and development tool configuration. |
| `uv.lock` | Locks dependency versions for reproducible installations. |
| `.python-version` | Specifies the Python version used by the project. |
| `.env.example` | Provides a template of required environment variable names. |
| `.gitignore` | Excludes files and directories from Git tracking. |
| `.dockerignore` | Excludes unnecessary files from Docker build contexts. |
| `.pre-commit-config.yaml` | Configures checks that run before Git commits. |
| `Dockerfile` | Defines the default Docker image build. |
| `compose.yaml` | Coordinates local containers and services. |
| `Makefile` | Provides shortcuts for common development commands. |
| `CHANGELOG.md` | Records important project changes between versions. |
| `CONTRIBUTING.md` | Explains how developers should contribute. |
| `LICENSE` | Defines the terms under which the project can be used. |
| `SECURITY.md` | Explains how to report security vulnerabilities. |

---

### 15. How the Components Work Together

Consider an example where a user wants to investigate a bank.

1. **Ingestion:** `ingestion/` retrieves the bank's sustainability report and financing dataset.
2. **Data Engineering:** `data_engineering/` cleans and standardises the financing records.
3. **Database:** `database/` stores structured information.
4. **NLP:** `nlp/` identifies environmental commitments from the report.
5. **Analytics:** `analytics/` calculates financing metrics and the Greenwashing Index.
6. **RAG:** `rag/` retrieves supporting passages from sustainability documents.
7. **Agents:** `agents/` coordinates the investigation and combines the available evidence.
8. **API:** `api/` exposes the results to the frontend.
9. **Frontend:** `frontend/` displays the findings and supporting evidence.
10. **Monitoring:** `monitoring/` tracks application performance and execution.

Testing, CI/CD, Docker, and infrastructure support these processes across development and deployment environments.

---

### 16. Getting Started as a New Developer

#### Step 1: Understand the project

Start by reading:

1. `README.md`
2. `docs/architecture/system_architecture.md`
3. `docs/architecture/data_architecture.md`
4. `docs/governance/data_sources.md`

#### Step 2: Set up the development environment

Requirements:

- Python 3.12
- Git
- Docker Desktop
- `uv`
- VS Code or another Python IDE

Clone the repository:

```bash
git clone <repository-url>
cd greenwashing-intelligence
```

Create and activate the virtual environment:

```bash
uv sync
```

Create your local environment file:

```bash
cp .env.example .env
```

Populate the required local settings. Never commit `.env`.

#### Step 3: Understand the codebase

Explore the following folders in order:

1. `src/greenwashing/config/`
2. `src/greenwashing/ingestion/`
3. `src/greenwashing/data_engineering/`
4. `src/greenwashing/analytics/`
5. `tests/`

This gives you an understanding of configuration, data collection, data processing, business calculations, and testing before moving into AI components.

#### Step 4: Run tests

```bash
uv run pytest
```

Run code quality checks:

```bash
uv run ruff check .
uv run mypy src/
```

#### Step 5: Start the local application

When the Docker Compose configuration and application services are implemented:

```bash
docker compose up --build
```

Use the service URLs documented in the project README.

#### Step 6: Understand the contribution process

1. Create a feature branch.
2. Make changes in the relevant module.
3. Add or update tests.
4. Run linting and tests locally.
5. Commit your changes.
6. Open a pull request.
7. Address review comments.
8. Merge after required checks and approvals pass.

---

### 17. Development Guidelines

All developers should follow these principles:

**Code organisation**
- Keep modules focused on a single responsibility.
- Put reusable functions in `src/`.
- Keep operational entry points in `scripts/`.
- Avoid duplicating business logic.

**Data management**
- Preserve source information and provenance.
- Validate data before using it in analysis.
- Keep raw and transformed datasets separate.
- Document schemas and transformations.

**AI and evidence**
- Ground generated answers in retrieved evidence.
- Preserve source URLs, publication dates, and document references.
- Treat external document content as untrusted input.
- Distinguish missing financing information from zero financing.
- Do not allow AI-generated claims to replace verified financial calculations.

**Testing**
- Write tests for new functionality.
- Test data transformations and scoring calculations.
- Mock external services where appropriate.
- Evaluate NLP, RAG, and agent outputs separately.

**Security**
- Never commit secrets or credentials.
- Validate external inputs.
- Restrict agent tools and permissions.
- Record important application and agent activities.

**CI/CD**
- Do not commit directly to the protected main branch.
- Use pull requests for code changes.
- Ensure automated checks pass before merging.
- Deploy through controlled environments.

---

### 18. Recommended Development Sequence

The repository is designed to support the complete project, but not every module needs to be implemented immediately.

| Milestone | Development focus | Main folders |
|---|---|---|
| M0 | Repository setup, Git, configuration, and initial CI | `.github/`, `configs/`, root files |
| M1 | Web scraping and PDF extraction | `ingestion/`, `scripts/` |
| M2 | Data engineering and validation | `data_engineering/`, `database/`, `data/` |
| M3 | NLP and Greenwashing Index | `nlp/`, `analytics/` |
| M4 | API and dashboard | `api/`, `frontend/` |
| M5 | RAG implementation | `rag/` |
| M6 | Agentic AI workflow | `agents/` |
| M7 | Advanced testing and CI/CD | `tests/`, `.github/` |
| M8 | Docker and Azure deployment | `docker/`, `infrastructure/` |
| M9 | Monitoring, security, and optimisation | `monitoring/`, `docs/governance/` |

**Important:** This is the planned target architecture. Some folders and files may initially contain only basic implementations or be added as the corresponding milestone begins.

---

### 19. Final Architecture Principle

The project separates responsibilities into distinct layers:

- **Ingestion** collects information.
- **Data Engineering** makes information reliable.
- **NLP** identifies and classifies sustainability claims.
- **Analytics** calculates measurable financial indicators.
- **RAG** retrieves supporting evidence.
- **Agentic AI** coordinates investigation tasks.
- **API and Frontend** make the results accessible.
- **CI/CD and Infrastructure** make the application testable, deployable, and maintainable.

The objective is to build a modular, reproducible, evidence-based platform that can evolve from a simple web-scraping project into a production-ready Data Engineering and AI application.