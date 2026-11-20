#! /bin/bash

PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -q -c"

SERVICES=$($PSQL "select * from services")
echo -e "\n~~~~~ MY SALON ~~~~~"
echo -e "\nWelcome to My Salon, how can I help you?\n"

MAIN_MENU(){
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  echo "$SERVICES" | while read SERVICE_ID BAR SERVICE
  do
    echo "$SERVICE_ID) $SERVICE"
  done
  read SERVICE_ID_SELECTED

  case $SERVICE_ID_SELECTED in
    1) CUT ;;
    2) COLOR ;;
    3) PERM ;;
    *) MAIN_MENU "I could not find that service. What would you like today?" ;;
  esac
}

INSERT_CUSTOMER(){
  PHONE=$1
  echo -e "\nI don't have a record for that phone number, what's your name?"
  read CUSTOMER_NAME
  $PSQL "insert into customers(name, phone) values('$CUSTOMER_NAME', '$PHONE')"
}

BOOK_APPOINTMENT(){
  PHONE=$1
  SERVICE_ID=$2
  echo -e "\nWhat time would you like your cut, $CUSTOMER_NAME?"
  read SERVICE_TIME
  CUSTOMER=$($PSQL "select customer_id, name from customers where phone = '$PHONE'")    
  echo "$CUSTOMER" | while read CUSTOMER_ID BAR CUSTOMER_NAME
  do    
    $PSQL "insert into appointments(time, customer_id, service_id) values('$SERVICE_TIME', $CUSTOMER_ID, $SERVICE_ID)"
    echo -e "\nI have put you down for a cut at $SERVICE_TIME, $CUSTOMER_NAME."
  done
}

CUT(){
  echo -e "\nWhat's your phone number"
  read CUSTOMER_PHONE
  CUSTOMER=$($PSQL "select customer_id, name from customers where phone = '$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER ]]
    then
      INSERT_CUSTOMER $CUSTOMER_PHONE
      BOOK_APPOINTMENT $CUSTOMER_PHONE 1
    else
      BOOK_APPOINTMENT $CUSTOMER_PHONE 1
  fi
}

COLOR(){
  echo -e "\nWhat's your phone number"
  read CUSTOMER_PHONE
  CUSTOMER=$($PSQL "select customer_id, name from customers where phone = '$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER ]]
    then
      INSERT_CUSTOMER $CUSTOMER_PHONE
      BOOK_APPOINTMENT $CUSTOMER_PHONE 2
    else
      BOOK_APPOINTMENT $CUSTOMER_PHONE 2
  fi
}

PERM(){
  echo -e "\nWhat's your phone number"
  read CUSTOMER_PHONE
  CUSTOMER=$($PSQL "select customer_id, name from customers where phone = '$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER ]]
    then
      INSERT_CUSTOMER $CUSTOMER_PHONE
      BOOK_APPOINTMENT $CUSTOMER_PHONE 3
    else
      BOOK_APPOINTMENT $CUSTOMER_PHONE 3
  fi
}
MAIN_MENU


