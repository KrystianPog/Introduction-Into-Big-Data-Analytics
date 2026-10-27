#!/bin/bash

# Check if file is provided
if [ -z "$1" ]; then
    echo "No argument passed."
    exit 1
fi

# URL of the dictionary
url="https://raw.githubusercontent.com/dwyl/english-words/master/words.txt"
content=$(wget $url -q -O - | tr '[:upper:]' '[:lower:]')

cat "$1" | \
tr '[:upper:]' '[:lower:]' | \
tr -c '[:alnum:]' '\n' | \
while read -r line; do
    for word in $line; do
        if ! echo "$content" | grep -q "$word"; then
            echo $word
        fi
    done
done