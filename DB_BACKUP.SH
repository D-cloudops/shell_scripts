#!/bin/bash  

user="root"
password="passwd"

timestamp=$(date +%d%m%H%M)
mysqldump -u=${user} -p=${password} mydata | grep -z /backup/mydata-backup-${timestamp}.sql.gz
