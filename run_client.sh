#!/bin/bash
if [ "$#" -lt 2 ]; then
   echo "Usage: $0 <server_host> <server_port> [options]"
   exit 1
fi
java -cp "bin:lib/mysql-connector-java-8.0.17.jar" com.chatroom.client.ClientExec "$@"
