#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

tail -n +2 games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  TEAM=$($PSQL "SELECT NAME FROM TEAMS WHERE NAME = '$WINNER'")
  if [[ -z  $TEAM ]]
  then
    # insert winner
    $PSQL "INSERT INTO TEAMS(name) VALUES('$WINNER')"
  else 
    TEAM=$($PSQL "SELECT NAME FROM TEAMS WHERE NAME = '$OPPONENT'")

    if [[ -z  $TEAM ]]
    then
      # insert opponent 
      $PSQL "INSERT INTO TEAMS(name) VALUES('$OPPONENT')"      
    fi
  fi  
done

tail -n +2 games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  WINNER_ID=$($PSQL "SELECT TEAM_ID FROM TEAMS WHERE NAME = '$WINNER'")
  OPPONENT_ID=$($PSQL "SELECT TEAM_ID FROM TEAMS WHERE NAME = '$OPPONENT'")
  $PSQL "INSERT INTO Games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)"
done
