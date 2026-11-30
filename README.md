# Mapline

*The world's headlines, mapped.*

Location-aware, LLM-powered news sentiment analysis. Mapline aggregates global news from various RSS feeds, uses Google's Gemini LLM to analyze the sentiment and geographical focus of each article, and projects the data onto an interactive 3D globe and a dynamic dashboard.

## 🏗️ Architecture

Mapline uses a modern, decoupled architecture designed for free-tier cloud deployment:

* **Database (`MongoDB Atlas`)**: The single source of truth storing RSS sources, raw articles, and processed sentiment data.
* **Worker (`Python`)**: A background job that fetches RSS feeds, batches articles, runs them through the Gemini LLM for analysis, and performs database cleanup (pruning articles older than 7 days).
* **API Server (`Node.js / Express`)**: A lightweight backend that reads pre-computed data from MongoDB and serves it to the frontend. It also exposes a secure trigger endpoint for the worker.
* **Frontend (`React / Vite`)**: An interactive "cartographer's dossier" dashboard featuring a 3D globe (`react-globe.gl`), live story feeds, and top headlines.
* **Automation (`GitHub Actions`)**: An hourly cron job that securely triggers the worker via the API.

## 🌟 Key Features

* **AI Sentiment & Location Extraction**: Uses Gemini to parse unstructured news text and identify the primary countries involved and the overall sentiment (positive/neutral/negative).
* **Top Headlines Deduplication**: Employs a Greedy Maximal Marginal Relevance (MMR) algorithm with Jaccard Similarity to rank the most important news while aggressively penalizing redundant stories about the same event.
* **Automated Pipeline**: 100% hands-off operation. GitHub Actions triggers the ingestion, Gemini analysis, and database cleanup every hour.
* **Visual Design**: Styled as a cartographer's dossier using custom CSS variables, featuring dark ink backgrounds, parchment-colored story cards, and brass gold accents.

## 🚀 Deployment

The app is containerized and deployed across free-tier cloud providers:
* **Frontend**: Hosted on Vercel.
* **Backend & Worker**: Packaged into a unified Docker container and hosted as a single Web Service on Render.
* **Database**: Hosted on MongoDB Atlas (Free Sandbox).
* **Automation**: Managed via GitHub Actions (`.github/workflows/trigger_worker.yml`).

## 💻 Local Development

**Prerequisites:** Node.js 20+, Python 3.11+, and a MongoDB instance (local or Atlas).

**1. Setup Database & Worker**
```bash
cd worker
python -m venv venv
source venv/bin/activate  # Or `venv\Scripts\activate` on Windows
pip install -r requirements.txt

# Set up environment variables (MONGODB_URI, GEMINI_API_KEY, etc.)
cp .env.example .env

# Run the full pipeline (auto-seeds, ingests, analyzes, and cleans up)
python run.py all
```

**2. Start API Server**
```bash
cd server
cp .env.example .env
npm install
npm run dev
```

**3. Start Frontend**
```bash
cd client
npm install
npm run dev
```
