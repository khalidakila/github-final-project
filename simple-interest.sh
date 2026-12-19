#!/usr/bin/env bash
# Calculate simple interest: principal * annual interest rate * time / 100.

read -r -p "Enter the principal amount: " principal
read -r -p "Enter the annual rate of interest (%): " rate
read -r -p "Enter the time period (years): " time

number='^[0-9]+([.][0-9]+)?$'
if ! [[ $principal =~ $number && $rate =~ $number && $time =~ $number ]]; then
  echo "Error: enter non-negative numbers for all three values." >&2
  exit 1
fi

awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {printf "Simple interest: %.2f\n", p*r*t/100}'
