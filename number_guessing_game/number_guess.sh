#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=guess_game -t --no-align -c"

NAME () {
  echo Enter your username:
  read NAME
  USERNAME=$($PSQL "SELECT username FROM users WHERE username='$NAME'")
  if [[ ! -z $USERNAME ]]
  then
    GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
    BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME'")
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  else
    echo "Welcome, $NAME! It looks like this is your first time here."
    NEW_USER=$($PSQL "INSERT INTO users VALUES('$NAME', 0, 1000)")
    USERNAME=$NAME
    GAMES_PLAYED=0
    BEST_GAME=1000
  fi
  GAME
}

GAME () {
  RANDOM_NUMBER=$(( ($RANDOM % 1000) +1 ))
  echo $RANDOM_NUMBER
  echo "Guess the secret number between 1 and 1000:"
  read GUESS
  TRIES=1
  while (( $GUESS != $RANDOM_NUMBER ))
  do
    if [[ $GUESS =~ ^[0-9]+$ ]]
    then
      if (( GUESS > RANDOM_NUMBER ))
      then
        echo "It's lower than that, guess again:"
        read GUESS
        ((TRIES++))
      elif (( GUESS < RANDOM_NUMBER ))
      then
        echo "It's higher than that, guess again:"
        read GUESS
        ((TRIES++))
      fi
    else
      echo That is not an integer, guess again:
      read GUESS
    fi
  done
  ((GAMES_PLAYED++))
  SAVE_INFO
}

SAVE_INFO () {
  INSERT_NEW_INFO=$($PSQL "UPDATE users SET games_played='$GAMES_PLAYED' WHERE username='$USERNAME'")
  if (( TRIES < BEST_GAME ))
  then
    INSERT_NEW_BEST=$($PSQL "UPDATE users SET best_game='$TRIES' WHERE username='$USERNAME'")
  fi
  if (( $TRIES == 1 ))
  then
    echo "You guessed it in $TRIES try. The secret number was $RANDOM_NUMBER. Nice job!"
  else
    echo "You guessed it in $TRIES tries. The secret number was $RANDOM_NUMBER. Nice job!"
  fi
}

NAME