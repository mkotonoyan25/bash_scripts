#!/bin/bash

#Checks if a specific user exists on the system.
#If the user exists, display their home directory and shell.
#If the user doesn't exist, prompt to create the user with default settings.
#Ensure the script runs with sudo, and if not, prompt for it.

if [[ $EUID -ne 0 ]];then
	echo "Please run this script as root (using sudo)"
  exit 1
fi

read -p "Enter the username ( Enter it with [ sudo ]: " USER

if id "$USER" &>/dev/null; then
	echo "User $USER exists"
	echo "Home directory: $(cat /etc/passwd | grep "^$USER:" | cut -d: -f7)"
else
	echo "User '$username' does not exist."
read -p "Do you want to create the user $USER? (y/n)" response

if [[ "$response" == "y" ]]; then
read -p "Enter the shell for the user (e.g., /bin/bash): " shell
    useradd -m -s "$shell" "$username"
    if [ $? -eq 0 ]; then
      echo "User '$username' created successfully."
    else
      echo "Failed to create user '$username'."
    fi
  else
    echo "User creation skipped."
  fi
fi
