#!/bin/bash

dir="/home/secure_vault"

if [ ! -d "$dir" ] 
then 
echo "Error: secure_vault does not exist"
exit 1
fi

update_permissions() {
file="$1"
default_perm="$2"

echo
echo "Current permission for $file:"
ls -l "$dir/$file"

read -p "Do you want to update the permissions for $file? (y/n): " answer

if [ "$answer" = "y" ] 
then
	read -p "Enter new permission (e.g., 600) or press Enter for default: " new_perm

if [ -z "$new_perm" ] 
then
chmod "$default_perm" "$dir/$file"
else
chmod "$new_perm" "$dir/$file"
fi
else
chmod "$default_perm" "$dir/$file"
fi
}

update_permissions "keys.txt" 600
update_permissions "secrets.txt" 640
update_permissions "logs.txt" 644

# Display final permissions
echo
echo "Final file permissions:"
ls -l "$dir"
