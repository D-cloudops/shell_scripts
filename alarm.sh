#!/bin/bash

cpu=$(top -bn1 | grep -i "cpu(s)" | awk -F ',' '{print $1 $2}' | awk '{print $2+$4}')
mem=$(free  | grep Mem | awk  '{print (100-(($4/$2)*100))}')

if (( $(echo "${cpu} > 80" | bc -l)  ||  $(echo "${mem} > 80" | bc -l) ))
    then
            echo "Utilization of server is high CPU: ${cpu}, Memory: ${mem} " 
fi 




#!/bin/bash

read -p "Enter the choice array or check" choice

array(){
    myarray=("dan" "lana" "julia" "lisa" "angelina")
    echo "the first one is ${myarray[0]}"
    echo "the second one is ${myarray[1]}"
    echo "the third one is ${myarray[2]}"
    echo  " the total no is ${#myarray[@]}"
    echo "the top 3 is ${myarray[@]:0:3}"
    echo "All are ${myarray[@]}"
}

check(){
    read -p "enter the name" name
    if [[ -z ${name} ]]
    then 
        echo "Kindly enter the name"
    else
        set -x
        echo "the name is ${name}"
    fi 
}

loop_while(){
    i=1
    while [[ ${i} -lt 10 ]]
    do 
            echo "the number list is $i\n"
            ((i++))
    done
}

loop_until(){
    i=1
    until [[ ${i} -lt 10 ]]
    do 
            echo "the number list is $i\n"
            break 3
            ((i++))
    done
}

loop_for(){
    echo "list of numbers"
    for((a=1;a<10;a++))
    do 
        echo ${a}
    done
}

arg_test(){
    echo "the first name is $1"
    echo "the DOB is $2"
}

case ${choice} in 
    array)
            array
            ;;
    check)
            check
            ;;
    loop_while)
            loop_while
            ;;
    loop_until)
            loop_until
            ;;
    loop_for)
            loop_for
            ;;
    arg_test)
            arg_test "DAN" "04.12.1996"
            ;;
    *)
            echo "enter the right choice"
            ;;
esac



#!/bin/bash

memory(){
    mem=$(free | grep -i mem | awk '{print (100-(($4/$2)*100))}')
    echo " the memory used percentage is: ${mem}"
}

disk(){
    echo " the filesystem used percentage is"
    df -h | awk '{print $1 "-" $5}'
}

kernel_version(){
    echo " the kernel verison is"
    hostnamectl | grep -i kernel
}

green='\e[32m'
blue='\e[34m'
clear='\e[0m'

menu(){
    echo -ne "
    ${green} please select the below list
    ${blue} memory
     disk
    kernel_version $clear" 
    \n
    read -p "Select the metrics: " metric   
case ${metric} in
memory)
    memory
    ;;
disk)
    disk
    ;;
kernel_version)
    kernel_version
    ;;
*)
    echo "select the correct metric"
    ;;
esac
}

menu



#!/bin/bash

for (i=0;i<4;i++)
do
output=$(curl "https://quizapi.io/api/v1/questions?apiKey=c8c5U8omyMiw0MnY9Yq1VuQ7eR3zilEsYBKaNrYo&category=bash&difficulty=Easy&limit=10" | jq)

output=$(echo ${output} | jq .[${i}])

question=$(echo ${output}| jq .question)
answer_1=$(echo ${output}| jq .answers.answer_a)
answer_2=$(echo ${output}| jq .answers.answer_b)
answer_3=$(echo ${output}| jq .answers.answer_c)
answer_4=$(echo ${output}| jq .answers.answer_d)
answer_5=$(echo ${output}| jq .answers.answer_e)

echo "
Question: ${question}

Answers:
1) $answer_1
2) $answer_2
3) $answer_3
4) $answer_4
5) $answer_5
"
((i++))
done