#!/bin/bash

# Get Current Time
timestamp="`date +%Y%m%d%H%M%S`"
month="`date +%m`"
hour_24="`date +%H`"

echo "==========================================="
echo "Current DateTime: $timestamp"
echo "Month/Hour24:" $month $hour_24

# Set directory of wallpapers
wallpaperdir="$HOME/Pictures/Wallpaper"

# Determine if Wallpapers should be Holidays/Day/Night based on date and time
if [ $month == "10" ]; then
    # wallpaperdir="$HOME/Pictures/Wallpaper/halloween"
    echo "happy halloween <|:)"
elif [ $month == "12" ]; then
    # wallpaperdir="$HOME/Pictures/Wallpaper/xmas"
    echo "seasons greasons :0 XP"
elif [ $hour_24 -gt "6" ] && [ $hour_24 -lt "20" ]; then
    # wallpaperdir="$HOME/Pictures/Wallpaper/day"
    echo "day time :)"
else 
    # wallpaperdir="$HOME/Pictures/Wallpaper/night"
    echo "night time zzzz ;)"
fi    

# Get all files in wallpaperdir into an array
readarray -d '' array < <(find $wallpaperdir -type f -print0)
# echo ${array}


# Select file from array using a random index from 0 to the length of the files array
randompic=`printf "%s\n" "${array[RANDOM % ${#array[@]}]}"`

# Print chosen wallpaper
echo "Wallpaper Chosen: " "$randompic"

# Fix: https://unix.stackexchange.com/questions/596991/crontab-fails-at-switching-backgrounds-linux-mint
# ./discover_session_bus_address.sh unity

# # Set gnome desktop wallpaper using a URI path to the desired file
gsettings set org.gnome.desktop.background picture-uri "file://$randompic"














# Source - https://stackoverflow.com/a/5551080
# Posted by tamasgal, modified by community. See post 'Timeline' for change history
# Retrieved 2026-11-30, License - CC BY-SA 2.5