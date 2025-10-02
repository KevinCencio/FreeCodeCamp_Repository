#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"
echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n"

MAIN_MENU () {
    if [[ $1 ]]
    then
      echo -e "\n$1"
    fi
    AVAILABLE_SERVICES=$($PSQL "SELECT * FROM services ORDER BY service_id")
    echo "$AVAILABLE_SERVICES" | while read SERVICE_ID BAR NAME
    do
        echo -e "$SERVICE_ID) $NAME"
    done
    read SERVICE_ID_SELECTED
    case $SERVICE_ID_SELECTED in
    1) MAKE_APPOINTMENT ;; 
    2) MAKE_APPOINTMENT ;;
    3) MAKE_APPOINTMENT ;;
    4) MAKE_APPOINTMENT ;;
    5) MAKE_APPOINTMENT ;;
    *) MAIN_MENU "I could not find that service. What would you like today" ;;
    esac
}

MAKE_APPOINTMENT () {
    # get appointment info
    SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id='$SERVICE_ID_SELECTED'" | sed -r 's/^ *| *$//g')
    # get customer info
    echo -e "\nWhat's your phone number?"
    read CUSTOMER_PHONE
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'" | sed -r 's/^ *| *$//g')
    # if customer doesn't exist
    if [[ -z $CUSTOMER_NAME ]]
        then
        echo -e "\nI don't have a record for that phone numberm what's your name?"
        read CUSTOMER_NAME
        INSERT_CUSTOMER=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
    fi
    # get customer id
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
    echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
    read SERVICE_TIME
    INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(time, customer_id, service_id) VALUES('$SERVICE_TIME', '$CUSTOMER_ID', '$SERVICE_ID_SELECTED')")
    echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}

MAIN_MENU