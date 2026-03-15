#!/bin/bash

read -p "enter the directory to be searched: " dir
read -p "path to be searched: " path_searched


//using the built in condition statement in bash -d & -f 
if [[ -d /${path_searched}/${dir} ]];
 then
    echo " ${dir} is present"
 elif [[ -f /${path_searched}/${dir} ]];
    then
     echo " ${dir} is a file"
  else
    echo " ${dir} is not present"
fi


// Using for loop to iterate in the firectory
#!/bin/bash

read -p "enter the directory to be searched: " dir
read -p "path to be searched: " path_searched

for i in /$(path_searched)/*
  do
    if [[ -d ${i} ]];
      then
        echo " ${dir} is present"
        break;
    elif [[ -f ${i} ]];
      then
        echo " ${dir} is a file"
        break;
    else
        echo " ${dir} is not present"
        continue;
fi
done