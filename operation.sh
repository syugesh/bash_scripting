#!/bin/bash

while getopts "o:n:d" opt; do
  case $opt in
    o) OP="$OPTARG" ;;          
    n) NUMBERS="$OPTARG" ;;   
    d) DEBUG=1 ;;               
  esac
done


shift $((OPTIND - 1))

if [ ! -z "$NUMBERS" ]; then
  ALL_NUMBERS=("$NUMBERS" "$@")
else
  echo ""Usage: $0 -o operation -n num1 num2 [num3 ...] [-d]""
  exit 1
fi

if [[ "$OP" != "+" && "$OP" != "-" && "$OP" != "*" && "$OP" != "%" ]]; then
  echo "Invalid operation. Use + - * %"
  exit 1
fi

RESULT=${ALL_NUMBERS[0]}

for ((i=1; i<${#ALL_NUMBERS[@]}; i++))
do
  NUM=${ALL_NUMBERS[$i]}
  case $OP in
    +) RESULT=$((RESULT + NUM)) ;;
    -) RESULT=$((RESULT - NUM)) ;;
    \*) RESULT=$((RESULT * NUM)) ;;
    %) RESULT=$((RESULT % NUM)) ;;
  esac
done

echo "Result: $RESULT"

if [ "$DEBUG" = "1" ]; then
  echo "User: $(whoami)"
  echo "Script: $0"
  echo "Operation: $OP"
  echo "Numbers: ${ALL_NUMBERS[*]}"
fi
