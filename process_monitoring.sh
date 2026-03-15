#!/bin/bash

Process_check(){
read -p "Enter the process name" pname
echo "searching for the process"
echo "-------------------------"
error_log="process/"
#listing matching process
ps -aux | grep -i ${pname} | grep -v grep 

#ask if user want to kill the process
read -p "Enter Y/N based on your choice for killing the process" choice

if [[ "${choice}" -eq "Y" ]]
then 
    read -p "Enter the process pid: " pid
    mkdir -p ${error_log}
    if kill ${pid} 2>${error_log}/errot.log
    then 
        echo "process: ${pname} is killed successfully"
    else
        echo "Kindly check ${error_log} file for the error in killing process"
    fi
else    
    echo "Thanks!! BYE BYE"
fi
}

Top_Memory(){
    echo " Top memory consuming process\n"
    ps -eo pid,ppid,user,%cpu,%mem,comm --sort=-%mem | head -n 6
}

top_cpu(){
    echo "To CPU consuming proccess\n"
    ps -eo pid,ppid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6
}

echo "Press 1 for process check"
echo "press 2 for Process with most memory utilization"
echo "press 3 for process with most CPU utilization"

read -p "enter you choice" choice

case ${choice} in 
    1 ) Process_check ;;
    2 ) Top_Memory ;;
    3 ) top_cpu ;;
    * ) echo "enter valid choice" ;;
esac


