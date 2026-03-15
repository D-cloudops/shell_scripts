#!/bin/bash

log_file_dir="/var/log/"

for files in ${log_file_dir}/*.log
 do
    if (( -e ${files} && $(find -mtime +7 ${file}) ))
        then    
            echo "log: ${files} is removed"
            tar -czf  ${files}  ${files}.gz
            rm -f ${files}
    else
        continue;
done



