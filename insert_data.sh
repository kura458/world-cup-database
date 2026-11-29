#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# Read games.csv, skipping the header row
tail -n +2 games.csv | while IFS=',' read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # Insert both teams if they do not already exist,
  # then insert the game using their actual team IDs.
  $PSQL "
    WITH winner AS (
      INSERT INTO teams(name)
      VALUES('$WINNER')
      ON CONFLICT(name) DO UPDATE SET name = EXCLUDED.name
      RETURNING team_id
    ),
    opponent AS (
      INSERT INTO teams(name)
      VALUES('$OPPONENT')
      ON CONFLICT(name) DO UPDATE SET name = EXCLUDED.name
      RETURNING team_id
    )
    INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
    SELECT
      $YEAR,
      '$ROUND',
      winner.team_id,
      opponent.team_id,
      $WINNER_GOALS,
      $OPPONENT_GOALS
    FROM winner, opponent;
  "
done
