#!/bin/bash

CITY=$1
API_KEY=$WEATHER_API_KEY

if [ -z "$CITY" ]; then 
    echo "Usage: weather <City>."
    exit 1
fi

URL="https://api.openweathermap.org/data/2.5/weather?q=$CITY&appid=$API_KEY&units=metric"

curl -s "$URL" | jq -r '"City: \(.name)\nTemp: \(.main.temp)°C\nWeather: \(.weather[0].main)"'


