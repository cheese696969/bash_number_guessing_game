#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

if [[ ${#USERNAME} -gt 22 ]]; then
  echo "Username must be 22 characters or less."
  exit 0
fi

# Fetch user data
USER_DATA=$($PSQL "SELECT games_played, best_game FROM user_data WHERE username='$USERNAME';")

if [[ -n $USER_DATA ]]; then
  IFS="|" read GAMES_PLAYED BEST_GAME <<< "$USER_DATA"
  
  # For returning users
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
else
  # For new users, no best game yet
  echo -e "\nWelcome, $USERNAME! It looks like this is your first time here.\n"
  NEW_USER_SUCCESS=$($PSQL "INSERT INTO user_data(username) VALUES('$USERNAME');")
  GAMES_PLAYED=0
  BEST_GAME=""   # leave empty, so we don't show fake best game
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESSES=0
echo "Guess the secret number between 1 and 1000:"

while true; do
  read INPUT
  ((GUESSES++))

  if ! [[ $INPUT =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi
  if (( INPUT < SECRET_NUMBER )); then
    echo "It's higher than that, guess again:"
  elif (( INPUT > SECRET_NUMBER )); then
    echo "It's lower than that, guess again:"
  else
    echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    break
  fi
done

# Update best game only if:
# 1) The user has no previous best_game (new user), or
# 2) The current game is better than previous best
if [[ -z $BEST_GAME ]] || (( GUESSES < BEST_GAME )); then
  BEST_GAME=$GUESSES
fi
((GAMES_PLAYED++))

DATA_UPDATE_SUCCESS=$($PSQL "UPDATE user_data SET games_played = $GAMES_PLAYED, best_game = $BEST_GAME WHERE username = '$USERNAME';")