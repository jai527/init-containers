#!/bin/bash

if [ -f /secrets/mysql-secret-reader.txt ]; then
    password=$(cat /secrets/mysql-secret-reader.txt)

    echo "Password fetched successfully"

    # Export for use by application
    export MYSQL_ROOT_PASSWORD="$password"
    rm /secrets/mysql-secret-reader.txt
    exec /usr/local/bin/docker-entrypoint.sh mysqld
else
    echo "Secret file not found"
    exit 1
fi
