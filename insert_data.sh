#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
TRUNCUTE_RESULT=$($PSQL "truncate table games, teams")
cat ./games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WGOALS OGOALS
do
 if [[  $YEAR != 'year' ]]
 then
   # get winner id
   WINNER_ID=$($PSQL "select team_id from teams where name = '$WINNER'")
   # if not exists
   if [[ -z $WINNER_ID ]]
   then
    # insert into winner 
    INSERT_WINNER_RESULT=$($PSQL "insert into teams(name) values('$WINNER')")
    # get winner
    WINNER_ID=$($PSQL "select team_id from teams where name = '$WINNER'")
   fi
   OPONNENT_ID=$($PSQL "select team_id from teams where name = '$OPPONENT'")
    # if not exists
   if [[ -z $OPONNENT_ID ]]
   then
    # insert into winner 
    INSERT_OPPONENT_RESULT=$($PSQL "insert into teams(name) values('$OPPONENT')")
    # get winner
    OPONNENT_ID=$($PSQL "select team_id from teams where name = '$OPPONENT'")
   fi
   INSERT_GAMES_RESULT=$($PSQL "insert into games(year,round,winner_id, opponent_id, winner_goals, opponent_goals) values($YEAR,'$ROUND',$WINNER_ID,$OPONNENT_ID,$WGOALS,$OGOALS)")
 fi
done