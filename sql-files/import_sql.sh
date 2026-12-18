#!/bin/bash

export LC_ALL=C

shopt -s nullglob
files=(./*.sql)

if [ ${#files[@]} -eq 0 ]; then
    echo "No SQL files found."
    exit 1
fi

read -r -p "MariaDB username: " DB_USER
read -r -s -p "MariaDB password: " DB_PASSWORD
echo

for file in "${files[@]}"; do
    echo "Importing: $file"

    mariadb -u "$DB_USER" -p"$DB_PASSWORD" rathena < "$file"

    if [ $? -ne 0 ]; then
        echo "Import failed: $file"
        unset DB_USER
        unset DB_PASSWORD
        exit 1
    fi
done

unset DB_USER
unset DB_PASSWORD

echo "All SQL files imported successfully."