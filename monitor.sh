#!/bin/bash

CONFIG="services.conf"
LOGFILE="logs/monitor.log"

log() {
 message=$1
 level=$2
 echo "$(date '+%Y-%m-%d %H:%M:%S') [$level] $message" | tee -a $LOGFILE
}

restart_service() {
 service=$1
 log "Restarting service $service" ACTION
 sudo systemctl restart $service
}

restart_container() {
 container=$1
 log "Restarting container $container" ACTION
 docker restart $container
}

check_http() {
 name=$1
 url=$2

 code=$(curl -L -s -o /dev/null -w "%{http_code}" $url)

 if [ "$code" -ge 200 ] && [ "$code" -lt 400 ]; then
   log "$name HTTP OK ($code)" INFO
 else
   log "$name HTTP FAILED ($code)" WARN
 fi
}

check_process() {
 name=$1
 process=$2

 pgrep $process > /dev/null

 if [ $? -eq 0 ]; then
   log "Process $process running" INFO
 else
   log "Process $process NOT running" WARN
 fi
}

while true
do

while IFS=":" read name type target
do

 log "Checking $name" INFO

 if [ "$type" == "system" ]; then

   if systemctl is-active --quiet $name
   then
     log "$name service running" INFO
   else
     log "$name service stopped" WARN
     restart_service $name
   fi

   curl -s localhost:$target > /dev/null

   if [ $? -ne 0 ]; then
     log "Port $target not responding" WARN
     restart_service $name
   else
     log "Port $target OK" INFO
   fi

 fi


 if [ "$type" == "docker" ]; then

   running=$(docker inspect -f '{{.State.Running}}' $name 2>/dev/null)

   if [ "$running" == "true" ]; then
     log "$name container running" INFO
   else
     log "$name container stopped" WARN
     restart_container $name
   fi

   curl -s localhost:$target > /dev/null

   if [ $? -ne 0 ]; then
     log "Container port $target not responding" WARN
     restart_container $name
   else
     log "Container port $target OK" INFO
   fi

 fi


 if [ "$type" == "http" ]; then
   check_http $name $target
 fi


 if [ "$type" == "process" ]; then
   check_process $name $target
 fi

 log "--------------------------------" INFO

done < $CONFIG


sleep 10

done
