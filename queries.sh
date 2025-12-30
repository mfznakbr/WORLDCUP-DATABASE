#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Do not change code above this line. Use the PSQL variable above to query your database.

echo -e "\nTotal number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(WINNER_GOALS) FROM games")"

echo -e "\nTotal number of goals in all games from both teams combined:"
echo "$($PSQL "SELECT SUM(WINNER_GOALS) + SUM(OPPONENT_GOALS) FROM games")"

echo -e "\nAverage number of goals in all games from the winning teams:"
echo "$($PSQL "SELECT AVG(WINNER_GOALS) FROM games")"

echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo "$($PSQL "SELECT ROUND(AVG(WINNER_GOALS),2) FROM GAMES")"

echo -e "\nAverage number of goals in all games from both teams:"
echo "$($PSQL "SELECT AVG(WINNER_GOALS + OPPONENT_GOALS) FROM games")"

echo -e "\nMost goals scored in a single game by one team:"
echo "$($PSQL "SELECT MAX(WINNER_GOALS) FROM games")"

echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$($PSQL "SELECT count(winner_goals) FROM games WHERE WINNER_GOALS > 2")"

echo -e "\nWinner of the 2018 tournament team name:"
echo "$($PSQL "SELECT s.name FROM games as g JOIN teams as s ON g.winner_id = s.team_id WHERE g.round = 'Final' AND g.year = 2018")"

echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$($PSQL "SELECT s.name FROM teams AS s JOIN games AS g ON s.team_id IN (g.winner_id, g.opponent_id)WHERE g.round = 'Eighth-Final' AND g.year = 2014 ORDER BY s.name")"

echo -e "\nList of unique winning team names in the whole data set:"
echo "$($PSQL "SELECT DISTINCT s.name FROM teams as s JOIN games as g ON s.team_id = g.winner_id ORDER BY s.name")"

echo -e "\nYear and team name of all the champions:"
echo "$($PSQL "SELECT g.year, s.name FROM games as g JOIN teams as s ON g.winner_id = s.team_id WHERE g.round = 'Final' ORDER BY g.year")"

echo -e "\nList of teams that start with 'Co':"
echo "$($PSQL "SELECT DISTINCT s.name FROM teams AS s JOIN games AS g ON s.team_id IN (g.winner_id, g.opponent_id)WHERE s.name LIKE 'Co%' ORDER BY s.name")"
