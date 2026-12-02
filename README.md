# 🏆 World Cup Database

A PostgreSQL database project that stores FIFA World Cup match results and team information. Bash scripts load match data from a CSV file and run queries that summarize tournament statistics. This project was completed as part of the freeCodeCamp Relational Database Certification.

## Features

- Stores World Cup match results for the 2014 and 2018 tournaments included in the dataset.
- Imports match records from `games.csv`.
- Stores teams once and connects each game to its winner and opponent.
- Runs SQL reports for goals, averages, high-scoring matches, tournament finalists, and participating teams.

## Technologies

- PostgreSQL
- SQL
- Bash
- CSV
- Git and GitHub

## Database design

The `worldcup` database contains two main tables:

| Table | Purpose |
|---|---|
| `teams` | Stores each team with a unique team ID and name |
| `games` | Stores year, round, winner, opponent, and both teams' goal counts |

The `games` table has two foreign keys that reference `teams.team_id`: one for the winning team and one for the opposing team. This avoids repeating team names in every match record.

## Project files

- `games.csv` — Source match data.
- `insert_data.sh` — Reads the CSV file and inserts teams and games into PostgreSQL.
- `queries.sh` — Executes SQL queries that calculate tournament statistics.
- `worldcup.sql` — PostgreSQL backup containing the database schema, constraints, and sample data.

## Requirements

- PostgreSQL
- Bash shell
- A PostgreSQL role and database configured for the scripts. The scripts use the `freecodecamp` role; the import script also supports a `test` argument for the `worldcuptest` database.

## Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/kura458/world-cup-database.git
   cd world-cup-database
   ```

2. Ensure PostgreSQL is running and that the required database role and permissions are configured.

3. To load the CSV data into a prepared `worldcup` database, run:

   ```bash
   chmod +x insert_data.sh queries.sh
   ./insert_data.sh
   ```

   The import script reads `games.csv`, skips its header, inserts team records, and then inserts each match.

   Alternatively, the repository includes `worldcup.sql`, a database dump that can be restored with:

   ```bash
   psql -U postgres -f worldcup.sql
   ```

   **Important:** The SQL dump contains `DROP DATABASE worldcup;` before recreating the database. Review that statement and back up any existing database before restoring it. The dump also expects the `freecodecamp` role.

## Run the reports

After the `worldcup` database has been populated and the connection settings in `queries.sh` are correct:

```bash
./queries.sh
```

The script reports totals and averages for goals, the highest goals scored by one team in a game, games with more than two winning-team goals, the 2018 champion, teams in selected rounds, and tournament champions.

## Skills demonstrated

- Relational database design
- Primary keys, unique constraints, and foreign keys
- Importing structured CSV data with Bash
- SQL aggregation using SUM, AVG, ROUND, MAX, and COUNT
- Filtering, sorting, joins, and DISTINCT queries
- Automating database tasks with shell scripts

## Author

**Kura Lemma** · [GitHub](https://github.com/kura458)

---
*Completed as part of the freeCodeCamp Relational Database Certification.*
