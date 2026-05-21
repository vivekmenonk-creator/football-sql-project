# ⚽ Football Analytics — SQL Project

A SQL-based analytics project built on a fictional European football database.
It covers clubs, players, matches, goals, and transfers — and demonstrates a wide range
of SQL skills from basic queries to advanced window functions.

---

## 📁 Database Structure

The database consists of **5 tables**:

| Table | Description |
|---|---|
| `Football_Club` | Club details — name, city, country, founding year |
| `Football_Player` | Player info — name, nationality, age, position, club |
| `Football_Match` | Match records — teams, scores, date, stadium |
| `Football_Goal` | Goal logs — which player scored in which match |
| `Football_Transfer` | Transfer records — player, from/to club, fee, year |

---

## 🧠 SQL Concepts Covered

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- Filtering with `IN`, `BETWEEN`, `LIKE`
- Aggregations — `COUNT`, `AVG`, `MAX`, `MIN`
- `GROUP BY` and `HAVING`
- `JOIN` — including multiple joins in a single query
- Subqueries
- Common Table Expressions (CTEs) — `WITH`
- `CASE` statements for conditional logic
- Window Functions — `RANK() OVER()`, `PARTITION BY`

---

## 📌 Queries Included (20 Total)

| # | Query |
|---|---|
| 1 | List all forward players |
| 2 | Clubs founded before 1900 |
| 3 | Matches played in February 2024 |
| 4 | Players from England, Spain, or France |
| 5 | Total goals scored by each player |
| 6 | Average age of players by position |
| 7 | Highest and lowest transfer fee |
| 8 | Clubs with 'United' or 'Real' in their name |
| 9 | Players who scored more than 1 goal |
| 10 | Player names with their club names (JOIN) |
| 11 | Match details with home and away club names (multi-JOIN) |
| 12 | Player name, club, and total goals scored |
| 13 | All clubs and number of players they have |
| 14 | Transfer details with player and club names |
| 15 | Players older than the average age (subquery) |
| 16 | Classifying players into age groups (CASE) |
| 17 | Top 5 goal scorers |
| 18 | Players who scored more than 2 goals (CTE) |
| 19 | Rank players by total goals (RANK window function) |
| 20 | Rank players by goals within each position (PARTITION BY) |

---

## 🗂️ Files in This Repository

```
📦 football-sql-project
 ┣ 📄 project_1.sql         # All 20 SQL queries
 ┣ 📄 Football_Club.csv     # Club data
 ┣ 📄 Football_Player.csv   # Player data
 ┣ 📄 Football_Match.csv    # Match data
 ┣ 📄 Football_Goal.csv     # Goal data
 ┣ 📄 Football_Transfer.csv # Transfer data
 ┗ 📄 README.md
```

---

## 🛠️ Tools Used

- **MySQL** — Query execution
- **CSV files** — Raw data source

---

## 🚀 How to Run

1. Open MySQL Workbench (or any MySQL client)
2. Create a new schema: `CREATE DATABASE project1;`
3. Import the CSV files into their respective tables
4. Open `project_1.sql` and run the queries

---

## 👤 Author
Vivek Menon k 
Aspiring Data Analyst | SQL Enthusiast  
[LinkedIn Profile](https://www.linkedin.com/in/vivek-menon-k-b0a5981b6/)

