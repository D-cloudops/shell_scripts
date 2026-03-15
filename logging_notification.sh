#!/bin/bash

tail -fn0 /var/log/messages | where read line
do
    echo $line | egrep -i "refused|invalid|error|fail|lost|shut|down|offline"

    if [[ $? -eq 0]];
    then
        echo $line >> /tmp/error_log
    else
        continue;
    fi
done




notified_DL="dk04dec@gmail.com, danish04khan12@gmail.com"

if [[ -s /tmp/error_log ]]
then
    echo /tmp/error_log | sort | uniq | mail -s "error observed in servers" ${notified_DL}
    rm -f /tmp/error_log
fi


