#!/bin/bash

backup_dir="filesystem/tmp/back"
source_file="/root/log.txt"

if [[ -f ${source_file} ]]
    then
        file_name=$(echo ${source_file} | awk -F '/' '{print $NF}')
        tar -cvzf  ${backup_dir}/${file_name}_$(date +%d_%m_%H_%M).gz ${source_file}
        if [[ $? -eq 0 ]]
          then
              rm -f  ${source_file}
        fi
    else
        echo "log file not present"
fi

