#!/bin/bash

echo "Enter website name:"
read site

time=$(curl -o /dev/null -s -w "%{time_total}" --max-time 10 "https://$site")

if [ $? -eq 0 ]; then
    echo "Website Status: Online"
    echo "Response Time: $time seconds"
else
    echo "Website Status: Offline"
fi
