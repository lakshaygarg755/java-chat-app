#!/bin/bash
if [ "$#" -ne 4 ]; then
    echo "Usage: $0 <port> <db_host> <db_user> <db_pass>"
    exit 1
fi
java -cp "bin:lib/mysql-connector-java-8.0.17.jar" com.chatroom.server.ServerExec "$1" "$2" "$3" "$4"
