#!/bin/bash

backup_dir="filesystem/tmp/back"
source_file="filesystem/var/log/syslog"

if [[ -f ${source_file} ]]
    then   
        file_name=$(echo ${source_file} | awk -FS '/' '{print $NF}')
        tar -cvzf  ${backup_dir}/${file_name}_$(date +%d_%m_%H_%M).gz ${source_file}
    else
        echo "log file not present"
fi 


#!/bin/bash

read  "enter the file or directory to be backup" backup_file
read  "enter the source of backup" source_paths
read  "enter the destination of backuo" destination_path

if (( -e ${source_path}/${backup_file} ))
    then 
         tar -czf ${destination_path}/$(basename ${source_path}).tar.gz  ${source_path} 
         echo " Archieved file ${source_file}" >> /var/log/backup.log
fi
