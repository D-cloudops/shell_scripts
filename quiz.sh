#!/bin/bash 

#colors
green='\e[32m'
blue='\e[34m'
clear='\e[0m'
orange='\e[33m'
red='\e[31m'

if ! [[ -x $(which jq) ]]
    then
        echo "Install jq and re-run"
        exit 
fi 

#api URL & Endpoint 
url='quizapi.io'
quiz_endpoint='api/v1/questions'

#quiz session file 
temp_quiz=$(mktemp /tmp/temp-quiz.XXXXXX)

##
# Color Functions
##

ColorGreen(){
        echo -ne $green$1$clear
}
ColorBlue(){
        echo -ne $blue$1$clear
}
ColorRed(){
        echo -ne $red$1$clear
}
ColorOrange(){
        echo -ne $orange$1$clear
}

usage(){
    echo "usage $0 -a API_KEY -C Category -d Difficulty -t tags" 1>&2
    exit 1
}

set -x
while getopts "a:c:d:t:" opt 
do
   case "$opt" in 
    a)
      api_key=${OPTARG}
      ;;
    c)
      category=${OPTARG}
      ;;
    d) 
      difficulty=${OPTARG}
      ;;
    t)
      tag=${OPTARG}
      ;;
    *)
        usage
        ;;
    esac
done
set +x

function get_questions(){
        content=$( curl -Ls https://quizapi.io/api/v1/questions -G -d limit=1 -d category=${category} -d difficulty=${difficulty} -d apiKey=${api_key} -o ${temp_quiz}  )
       # cat ${temp_quiz}
}

check_question(){
    get_questions
    check=$(cat ${temp_quiz} | jq .[].question)
    if [[ -z check ]];  then
        echo "Error no questions present"; exit 
    else
        echo " the question is ${check}"   
    fi
}

formatting_ans(){
    get_questions
    question=$(cat ${temp_quiz}| jq .[0].question)
    answer_1=$(cat ${temp_quiz}| jq .[0].answers.answer_a)
    answer_2=$(cat ${temp_quiz}| jq .[0].answers.answer_b)
    answer_3=$(cat ${temp_quiz}| jq .[0].answers.answer_c)
    answer_4=$(cat ${temp_quiz}| jq .[0].answers.answer_d)
    answer_5=$(cat ${temp_quiz}| jq .[0].answers.answer_e)
    correct_answer_1=$(cat ${temp_quiz}| jq .[0].correct_answers.answer_a_correct)
    correct_answer_2=$(cat ${temp_quiz}| jq .[0].correct_answers.answer_b_correct)
    correct_answer_3=$(cat ${temp_quiz}| jq .[0].correct_answers.answer_c_correct)
    correct_answer_4=$(cat ${temp_quiz}| jq .[0].correct_answers.answer_d_correct)
    correct_answer_5=$(cat ${temp_quiz}| jq .[0].correct_answers.answer_e_correct)
    correct_answer_6=$(cat ${temp_quiz}| jq .[0].correct_answers.answer_f_correct)
    correct=$(cat ${temp_quiz}| jq .[0].correct_answer)
    multiple_answer=$(cat ${temp_quiz}| jq .[0].multiple_correct_answers)
    echo ${correct}
    echo ${multiple_answer}
    
}

check_multi_answer(){
    formatting_ans
    if [[ ${multiple_answer}  == '"true"' ]]
        then
            echo "$(ColorRed There are multiple answer)"
        else
            echo "$(ColorRed The correct option is 1)"
    fi
}

answer_value(){
    formatting_ans
    option=()
    correct_option=()
    
    for i in {1..5}
    do 
        option+=$(echo "\$${answer_${i}}")
       # correct_option+=${correct_answer_${i}}
    done

    echo ${option[@]}
} 

formatting_ans

