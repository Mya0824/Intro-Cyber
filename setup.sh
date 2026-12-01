#!/bin/bash

# The script must be run with the sudo command
# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("user1" "user2" "user3")

# create the users by looping through the array
for username in "${usernames[@]}"
do

# Deletes the directories, users, then adds the users and directories back
    sudo rm -rf /home/"$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
 done

    echo "Successfully created users"

# Makes the 2 directories called "homework" and "projects" for each user
   sudo mkdir /home/user1/homework
   sudo mkdir /home/user1/projects
   sudo mkdir /home/user2/homework
   sudo mkdir /home/user2/projects
   sudo mkdir /home/user3/homework
   sudo mkdir /home/user3/projects
  
   echo "Successfully created user directories"

# Creating the file, "homework1" and then echoing "My Answer" into the file
   sudo touch /home/user1/homework/homework1
   echo "My Answers" >/home/user1/homework/homework1

   echo "Successfully created homework1 and added 'My Answers' "
 
 # Creating a hard link with ln from the user1's file "homework1" to the user2's file "homework1" in their directories
   sudo ln /home/user1/homework/homework1 /home/user2/homework/homework1

   echo "Hard Link from user1 to user2"

# Created a symbolic link with ln -s from user1's file "homework1" to the user3's file "homework1" in their directories
   sudo ln -s /home/user1/homework/homework1 /home/user3/homework/homework1

   echo "Symbolic Link from user1 to user3"

# Using "cat" printed each user's file contents to the terminal 
   sudo cat /home/user1/homework/homework1
   sudo cat /home/user2/homework/homework1
   sudo cat /home/user3/homework/homework1

   echo "Print each contents of each user to the terminal"