# IPL Matches ETL Pipeline (2020–2023)

An end-to-end ETL pipeline built on IPL match data using Python, Pandas, SQLite, and Matplotlib.

## Pipeline Flow

```
ipl_matches.csv
      │
      ▼  EXTRACT
  Pandas DataFrame
  (inspect, clean, derive columns)
      │
      ▼  TRANSFORM
  SQLite SQL Queries
  (GROUP BY, aggregations, CASE WHEN, subqueries, JOINs)
      │
      ▼  LOAD
  ipl_etl.db
  (5 transformed tables written back to SQLite)
      │
      ▼  VISUALIZE
  Matplotlib Charts (saved to outputs/)
```

## Dataset

- **Source:** `data/ipl_matches.csv`
- **Coverage:** IPL seasons 2020, 2021, 2022, 2023
- **Rows:** 116 matches
- **Columns:** match_id, season, team1, team2, toss_winner, toss_decision, first/second batting team, scores, wickets, winner, win margin, player_of_match, venue, city

## Project Structure

```
etl-project/
├── data/
│   ├── ipl_matches.csv          # Raw dataset
│   └── ipl_etl.db               # SQLite DB (generated on run)
├── notebooks/
│   └── ipl_etl_pipeline.ipynb   # Full pipeline notebook
├── sql/
│   └── transformations.sql      # All SQL queries (standalone reference)
├── outputs/
│   ├── chart1_total_wins.png
│   ├── chart2_season_wins.png
│   ├── chart3_avg_score.png
│   └── chart4_defend_vs_chase.png
├── requirements.txt
└── README.md
```

## SQL Concepts Used

| Query | Concept |
|-------|---------|
| Total wins per team | GROUP BY, COUNT, ORDER BY |
| Season-wise wins | GROUP BY multiple columns |
| Avg first innings score | AVG, ROUND, GROUP BY |
| Toss advantage | CASE WHEN, SUM, percentage calc |
| Player of the Match | GROUP BY, COUNT, LIMIT |
| Chase wins | Subquery in FROM clause |
| Low-scoring wins | Subquery in WHERE clause with AVG |

## Charts Generated

| Chart | Insight |
|-------|---------|
| Bar — Total wins per team | Overall strongest teams 2020–2023 |
| Line — Season-wise wins | Performance trends across seasons |
| Horizontal bar — Avg first innings score | Best batting-first teams |
| Grouped bar — Defend vs Chase wins | Which teams are better chasers |

## How to Run

```bash
pip install -r requirements.txt
jupyter notebook notebooks/ipl_etl_pipeline.ipynb
```

Run all cells top to bottom. The DB and charts are auto-generated.

## Tech Stack

- **Python 3.10+**
- **Pandas** — data loading, cleaning, transformation
- **SQLite3** — SQL transformations via in-process DB
- **Matplotlib** — visualization
- **Jupyter Notebook** — interactive pipeline
