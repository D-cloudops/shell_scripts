#!/bin/bash

echo "--------------User Management---------------"
read -p "enter username: " user_name


echo "Press 1 to create the user"
echo "Press 2 to check if user exists"
echo "press 3 to show user's home and shell"
echo "press 4 if needed to add to a sudo group"
echo "press 5 to delete a user"



create_user(){
    #read -p "enter username" user_name
    read -p "enter the Description of user" comments
    useradd -c "${comments}" ${user_name}
    exit 1
}

user_exists(){
    #read -p "enter username" user_name
    check=$(cat /etc/passwd | grep -i ${user_name} | awk -F ':' '{print $1}' | wc -w)

    if [[ ${check} -gt 0 ]]
        then
            echo "User: ${user_name} exists"
            return 0
        else
            echo "User: ${user_name} does not exists"
               return 1
    fi
}

home_shell(){
    #read -p "enter username" user_name
    cat /etc/passwd | grep -i ${user_name} | awk -F ':' '{print   "Home Directory: " $6 " and shell is: " $7}'
}

sudo_grp(){
    #read -p "enter username" user_name
    user_exists
    if (( $? ==  0 ))
    then
         usermod -G wheel ${user_name}
         echo "${user_name} has been made a sudo group"
    fi
}

delete_user(){
    #read -p "enter username" user_name
    user_exists
    if (( $? ==  0 ))
     then
        echo "deleting user"
         userdel ${user_name}
     fi
}

read -p "Enter the action to be taken on user: " choice

case ${choice} in
    1 ) create_user ;;
    2 ) user_exists ;;
    3 ) home_shell ;;
    4 ) sudo_grp  ;;
    5 ) delete_user ;;
    * ) echo "select an appropiate action"
esac
 