#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("user1" "user2" "user3")

# create the users by looping through the array
for username in "${usernames[@]}"
do

# Deletes the directories, users, then adds them back
    sudo rm -rf /home/"$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
 done

    echo "Successfully created users"

# Makes the 2 directories for each user
   sudo mkdir /home/user1/homework
   sudo mkdir /home/user1/projects
   sudo mkdir /home/user2/homework
   sudo mkdir /home/user2/projects
   sudo mkdir /home/user3/homework
   sudo mkdir /home/user3/project
  
   echo "Successfully created user directories"

   sudo touch /home/user1/homework/homework1

   sudo echo "My Answers" > /home/user1/homework/homework1

   echo "Successfully created homework1 and added 'My Answers' "
 
   sudo ln /home/user1/homework/homework1 /home/user2/homework/homework1

   echo "Hard Link from user1 to user2"