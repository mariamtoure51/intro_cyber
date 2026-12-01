#!/bin/bash
./create_users.sh
# This script creates multiple users based on an array of usernames and their home directories.



user1=atanaka
user2=alee
user3=rpatel

sudo mkdir /home/"$user1"/homework
sudo mkdir /home/"$user1"/projects
echo Created directory for "$user1".
# Create homework and projects directory in users home directory.

sudo mkdir /home/"$user2"/homework
sudo mkdir /home/"$user2"/projects
echo Created directory for "$user2".
# Create homework and projects directory in users home directory.

sudo mkdir /home/"$user3"/homework
sudo mkdir /home/"$user3"/projects
echo Created directory for "$user3".
# Creates homework and projects directories in users home directory.

sudo touch /home/"$user1"/homework/homework1 && echo "My Answers" | sudo tee /home/"$user1"/homework/homework1
echo Created file and echoed My Answers in file.
# Creates a file names 'homework1' in "$user1" homework directory and echoes the line "My Answers".

sudo ln /home/"$user1"/homework/homework1 /home/"$user2"/homework/homework1
# Creates a hard link  from homework1 in User 2s homework directory to homework1 in User 1s homework directory.
echo Created hard link
sudo ln -s /home/"$user1"/homework/homework1 /home/"$user3"/homework/homework1
echo Created symbolic link

sudo cat /home/"$user1"/homework/homework1
sudo cat /home/"$user2"/homework/homework1
sudo cat /home/"$user3"/homework/homework1
# Displays the contents of homework1 to the terminal for the user.
echo Displayed contents

echo Completed setup.