#!/bin/bash

read -p "Enter the log file to search for errors" log_file

if [[ -f ${log_file} ]]
then 
    grep -iE "error|fail|critical" ${log_gilr} >> /tmp/alerts.log
    echo /tmp/alerts/log
else
        echo "file not found"
fi


for real time monitoring 

tail -fn0 ${log_file} | grep --line-buffered -Ei "error|fail|critical"  

#--line-buffered is to ensure immediate output per matching line
