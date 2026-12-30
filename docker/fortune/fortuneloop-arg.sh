#!/bin/sh
trap "exit" SIGINT
mkdir /var/htdocs/
INTERVAL=$1
echo "Start fortune loop with $INTERVAL interval"
while :
    do 
        echo $(date) writing fortune to /var/htdocs/index.html
        /usr/games/fortune > /var/htdocs/index.html
        sleep $INTERVAL
done