# 🏏 Cricbuzz LiveStats
> Real-Time Cricket Insights & SQL-Based Analytics

A full-stack cricket analytics dashboard built with **Python**, **Streamlit**, and **PostgreSQL**, integrated with the **Cricbuzz RapidAPI**.

---

## 📁 Project Structure

```
cricbuzz_app/
├── main.py                        # Streamlit app entry point
├── schema.sql                     # PostgreSQL schema + sample data
├── requirements.txt
├── README.md
├── .streamlit/
│   ├── secrets.toml.example       # Template for credentials
│   └── secrets.toml               # ← YOU CREATE THIS (see step 3)
├── pages/
│   ├── home.py                    # Home / setup page
│   ├── live_matches.py            # Live / Recent / Upcoming matches
│   ├── player_stats.py            # Batting & bowling rankings
│   ├── sql_analytics.py           # 25 SQL practice queries
│   └── crud_operations.py         # Full CRUD UI
└── utils/
    ├── db_connection.py           # PostgreSQL helpers
    ├── api_client.py              # Cricbuzz REST API client
    └── sql_queries.py             # All 25 SQL queries
```

---

## ⚙️ Setup

### 1. Install dependencies
```bash
pip install -r requirements.txt
```

### 2. Create & seed the PostgreSQL database
```bash
createdb cricbuzz_db
psql cricbuzz_db < schema.sql
```

### 3. Configure credentials
```bash
cp .streamlit/secrets.toml.example .streamlit/secrets.toml
```
Edit `.streamlit/secrets.toml`:
```toml
DB_HOST     = "localhost"
DB_PORT     = "5432"
DB_NAME     = "cricbuzz_db"
DB_USER     = "postgres"
DB_PASSWORD = "your_password"
RAPIDAPI_KEY = "your_rapidapi_key"
```

Get a free RapidAPI key: https://rapidapi.com/cricbuzz/api/cricbuzz-cricket

### 4. Run the app
```bash
streamlit run main.py
```

Open http://localhost:8501 in your browser.

---

## 🗄️ Database Tables

| Table | Description |
|-------|-------------|
| `teams` | International/domestic teams |
| `venues` | Cricket grounds with capacity |
| `players` | Player profiles |
| `series` | Tournament/series info |
| `matches` | Match details & results |
| `batting_stats` | Per-match batting performance |
| `bowling_stats` | Per-match bowling performance |
| `fielding_stats` | Catches, stumpings, run-outs |
| `career_stats` | Aggregated career statistics |

---

## 📊 Pages

| Page | Description |
|------|-------------|
| 🏠 Home | Setup guide & project overview |
| ⚡ Live Matches | Real-time scores from Cricbuzz API |
| 📊 Player Stats | ICC rankings (batting & bowling) |
| 🔍 SQL Analytics | 25 queries (Beginner→Advanced) + custom SQL |
| 🛠 CRUD Operations | Add/update/delete players, teams, venues, series, stats |

---

## 🧮 SQL Analytics Levels

- **🟢 Beginner (Q1–Q8)**: SELECT, WHERE, GROUP BY, ORDER BY
- **🟡 Intermediate (Q9–Q16)**: JOINs, subqueries, aggregates, CASE
- **🔴 Advanced (Q17–Q25)**: Window functions, CTEs, STDDEV, REGR_SLOPE

---

## 🔒 Security Notes
- Never commit `secrets.toml` to version control
- Add `.streamlit/secrets.toml` to `.gitignore`
- Use environment variables in production deployments
