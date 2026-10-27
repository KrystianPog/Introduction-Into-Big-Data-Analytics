#!/bin/bash

# URL of the website to check
WEBSITE_URL="https://www.w3.org/Consortium/Member/List"

# Download the HTML content of the website
wget -q -O - "$WEBSITE_URL" | \
# Extract all href links
grep -oP '(?<=href=")[^"]*' | \
while read -r link; do
    # Check if the link is absolute or relative
    if [[ "$link" =~ ^http ]]; then
        url="$link"
    else
        url="$WEBSITE_URL$link"
    fi

    # Check the link with curl
    status=$(curl -o /dev/null -s -w "%{http_code}\n" "$url")

    if [ $status == 404 ]; then
        echo "Link: $url - Status: $status"
    fi
done