#!/bin/bash
dir="/home/secure_vault"

# Creation of secure_vault directory
mkdir -p "$dir"

# Creation of files in secure_vault directory and addition of messages in them
echo "Welcome to encryption keys storage" > "$dir/keys.txt"
echo "Welcome to confidential data storage" > "$dir/secrets.txt"
echo "Welcome to system logs storage" > "$dir/logs.txt"

# Printing a success message
echo "Vault Setup added Successfully"

# Listing files in long format
ls -l "$dir"
