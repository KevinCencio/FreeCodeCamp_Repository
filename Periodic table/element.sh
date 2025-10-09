#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
else
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    ELEMENT=$($PSQL "SELECT * FROM elements NATURAL JOIN properties NATURAL JOIN types WHERE atomic_number=$1")
  else
    ELEMENT=$($PSQL "SELECT * FROM elements NATURAL JOIN properties NATURAL JOIN types WHERE symbol='$1' OR name='$1'")
  fi
  if [[ -z $ELEMENT ]]
  then
    echo "I could not find that element in the database."
    exit
  else
    IFS="|" read ID NUMBER SYMBOL NAME MASS MELTING BOILING TYPE <<< "$ELEMENT"
    echo -e "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  fi
fi