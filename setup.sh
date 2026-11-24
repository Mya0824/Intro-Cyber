#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("user1" "user2" "user3")

# create the users by looping through the array
for username in "${usernames[@]}"
do
sudo rm -rf /home/"$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
    mkdir {"projects"}
    mkdir {"homework"}
    done

    echo "Successfully created users"
