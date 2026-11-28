# Smart Inventory & Demand Forecasting System

Semester 6 BCA Team Project — an end-to-end inventory management and ML-powered demand forecasting platform.

## Tech Stack

- **Backend:** Python 3.11+, FastAPI, Uvicorn, Pydantic
- **Database:** PostgreSQL (SQLite supported for local development)
- **ML Pipeline:** Python, Pandas, Scikit-Learn
- **Frontend:** React, Vite, Tailwind CSS

## Project Structure

```text
├── backend/              # FastAPI application (API routes, models, services)
│   ├── app/
│   │   ├── api/          # Route handlers
│   │   ├── models/       # Pydantic schemas & ORM models
│   │   └── services/     # Business logic & ML integration
│   ├── main.py           # FastAPI entrypoint
│   ├── requirements.txt
│   └── .env.example
├── database/             # SQL schema and seed scripts
│   ├── schema.sql
│   └── seed_data.py
├── ml_pipeline/          # Demand forecasting models & training pipeline
│   └── forecaster.py
├── frontend/             # React + Vite + Tailwind CSS client
│   └── src/
│       ├── components/   # Reusable UI components
│       └── pages/        # Route-level pages
├── .gitignore
└── README.md
```

## Team & Role Division

| Role | Ownership | Branch Naming |
| :--- | :--- | :--- |
| **Team Lead** | Backend APIs, Database schema/seeding, ML forecasting pipeline, PR reviews | `feature/backend-*` |
| **Frontend Member 1** | Inventory management UI (product list, stock CRUD, low-stock alerts) | `feature/frontend-inventory` |
| **Frontend Member 2** | Analytics & forecasting UI (KPI cards, demand charts, trend reports) | `feature/frontend-analytics` |

## Git Workflow (Feature Branches & Pull Requests)

We use **`main`** for stable releases and **`develop`** for ongoing integration. **Never push directly to `main`.**

1. **Clone & switch to `develop`:**
   ```bash
   git clone https://github.com/LuciVoltX/Smart-Inventory-Demand-Forecasting-System.git
   cd Smart-Inventory-Demand-Forecasting-System
   git checkout develop
   ```

2. **Create a feature branch from `develop`:**
   ```bash
   git pull origin develop
   git checkout -b feature/frontend-inventory   # or feature/frontend-analytics / feature/backend-...
   ```

3. **Commit & push your changes:**
   ```bash
   git add .
   git commit -m "feat: add inventory table component"
   git push -u origin feature/frontend-inventory
   ```

4. **Open a Pull Request (PR):**
   - On GitHub, open a PR from your feature branch into `develop`.
   - Request a review from the Team Lead before merging.

## Local Setup

### Backend
```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate | macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
uvicorn main:app --reload
```

### Frontend
```bash
cd frontend
npm install
npm run dev
```
