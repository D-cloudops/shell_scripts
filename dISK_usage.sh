#!/bin/bash

log_file="/root/disk.log"
threshold=80

df -H | grep  -vE "Filesystem|tmpfs" | awk '{ print $(NF-1) }' | awk -F '%' '{ print $1 }' | while read -r line 
do
    if (( ${line} >> ${threshold} ))
    then
        disk=$(df -h | grep ${line} | awk '{ print $1 }')
        tee "${disk} utilization is high: ${line}" >> ${log_file}
        continue;
   fi
done
       echo " Space utilization is within the limit"



#!/bin/bash

usage=$(top -bn1 | grep -i "cpu(s)" | awk '{print ((100-$8))}')
cpu_usage=${usage%.*}
echo "$cpu_usage"