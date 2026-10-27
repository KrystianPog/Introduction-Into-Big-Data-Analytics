#!/bin/bash

# Check if directory is provided
if [ -z "$1" ]; then
    DIR=$(pwd)
else
    DIR=$1
fi

i=1

# Find all text files in the directory, concatenate them, convert to lowercase, replace non-alphanumeric characters with newlines,
# sort the words, count occurrences, sort by frequency, and print the top 10
find "$DIR" -type f -name "*.txt" -exec cat {} + | \
tr '[:upper:]' '[:lower:]' | \
tr -c '[:alnum:]' '\n' | \
sort | \
tr -s '\n' | \
uniq -c | \
sort -nr | \
while read -r line; do
    if [ $i -le 10 ]; then
        echo "$line"
        ((i++))
        number1=$(echo "$line" | tr -dc '[:digit:]')
    else
        number2=$(echo "$line" | tr -dc '[:digit:]')
        if [ $number1 == $number2 ]; then
            echo "$line"
        else
            break
        fi
    fi
done