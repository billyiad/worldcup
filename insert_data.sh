#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
tail -n +2 games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT W_GOALS O_GOALS
do
#cek winer
  WINNER_ID="$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")"
  if [[ -z "$WINNER_ID" ]];
  then
      echo "$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")"
      
  else
      echo "data $WINNER sudah ada"
  fi
  WINNER_ID="$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")"
#cek opponent
  OPPONENT_ID="$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")"
  if [[ -z "$OPPONENT_ID" ]];
  then
      echo "$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")"
      
  else
      echo "data $OPPONENT sudah ada"
  fi
  OPPONENT_ID="$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")"

#masukkan row ke teams
  echo "$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $W_GOALS, $O_GOALS)")"
done
