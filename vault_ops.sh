#!/bin/bash

dir="/home/secure_vault"
Secrets_file="$dir/secrets.txt"
Logs_file="$dir/logs.txt"
Keys_file="$dir/keys.txt"

if [ ! -d "$dir" ]
then
echo "Error: secure_vault does not exist."
exit 1
fi

while true
do
	echo
	echo "=== Secure Vault Menu ==="
	echo "1) Add Secret"
	echo "2) Update Secret"
	echo "3) Add Log Entry"
	echo "4) Access Keys"
	echo "5) Exit"
	echo "========================="
	read -p "Choose an option: " choice

case "$choice" in
1) 
read -p "Enter new secret: " secret
echo "$secret" >> "$Secrets_file"
echo "Secret added successfully."
;;

2) 
read -p "Enter text to replace: " old
read -p "Enter new text: " new

if grep -q "$old" "$Secrets_file"
then
sed -i "s/$old/$new/g" "$Secrets_file"
echo "Secret updated successfully."
else
echo "No match found."
fi
;;
3) 
read -p "Enter log message: " log
echo "$(date '+%Y-%m-%d %H:%M:%S') - $log" >> "$LOGS_FILE"
echo "Log entry added."
;;
4)
echo "ACCESS DENIED 🚫"
;;
5) 
echo "Exiting vault."
exit 0
;;
*) 
echo "Invalid option. Try again"
;;
esac

done
