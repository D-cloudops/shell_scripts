#!/bin/bash

services=("apache2" "mysql" "ssh")
for service in "${services[@]}";
do 
    if ( systemctl is-active ${service})
        then 
            echo "${service} is active"
        else    
            echo "$service is not running" | mail -s "${service} is stopped" danish04khan12@gmail.com
    fi 
done





#!/bin/bash

correct="linux"
tries=0
max_tries=3

while ( ${tries} -lt ${max_tries})
do 
    read -p " enter the password" passwd
    if [[ "${paswd}" -eq "${correct}" ]]
    then
        echo "password is correct"
        break;
    else
        echo "enter the correct password"
        (( tries++ ))
    fi 


#!/bin/bash

service="http"
log_file="/root/log/ssh.log"
timestamp=$(date +%F)

mkdir -p ${log_file}

if [ systemctl is-active ${service} ]
then 
    echo "service is up"
else
    echo "${service} is down"
    echo "${timestamp}: ${service} is down" >> ${log_file}
    systemctl restart ${service}

    if ( $? == 0 )
    then 
         echo "${timestamp}: ${service} is restarted"
    fi
fi
