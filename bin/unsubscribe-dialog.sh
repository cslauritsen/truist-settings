#!/bin/bash

# Extract and clean up the List-Unsubscribe header
HEADER=$(sed -n '/^List-Unsubscribe:/,/^[^\t]/p' | tr -d '\n\r' | tr -d '\t')

# Find the first http/https link inside angle brackets < >
URL=$(echo "$HEADER" | grep -oE 'https?://[^>]+' | head -n 1)

if [ -z "$URL" ]; then
    dialog --title "Unsubscribe" --msgbox "No HTTP unsubscribe link found in headers." 6 50
    clear
    exit 0
fi

# Format the URL as a clickable terminal hyperlink using OSC 8 (supported by Ghostty)
# Format: \e]8;;URL\e\Link Text\e]8;;\e\
CLICKABLE_LINK=$(printf "\e]8;;%s\e\\\\Click here to Unsubscribe\e]8;;\e\\\\" "$URL")

# Display the ncurses dialog box
dialog --title "Unsubscribe Link Found" \
       --yesno "Select 'Yes' to print the link to your terminal for clicking, or 'No' to exit.\n\nRaw URL:\n$URL" 12 70

RESPONSE=$?
clear

# If user selected 'Yes', print the clickable link
if [ "$RESPONSE" -eq 0 ]; then
    echo "--------------------------------------------------"
    echo -e "Ghostty Hyperlink: $CLICKABLE_LINK"
    echo "Raw Text URL:      $URL"
    echo "--------------------------------------------------"
    read -n 1 -s -r -p "Press any key to return to Mutt..."
fi

