#!/bin/bash

dir="/home/secure_vault"
report="$dir/vault_report.txt"

if [ ! -e "$report" ]; then	
	touch "$report"
fi

for file in "$dir"/*
do
	if [ -f "$file" ]
	then
		filename=$(basename "$file")
		size=$(stat -c%s "$file")
		mod_date=$(stat -c%y "$file")
		perms=$(stat -c%A "$file")
		numeric_perms=$(stat -c%a "$file")

		# write file info to the report
		echo "File Name: $filename" >> "$report"
		echo "Size (bytes): $size" >> "$report"
		echo "Last Modified: $mod_date" >> "$report"
		echo "Permissions: $perms" >> "$report"

		# Check for any permissions more open than 644
		if [ "$numeric_perms" -gt 644 ] 
		then
			echo "⚠️ SECURITY RISK DETECTED" >> "$report"
		fi
		# Separator
		echo "-----------------" >> "$report"
		fi
done

# Print confirmation
echo "Vault report has been created at $report "
