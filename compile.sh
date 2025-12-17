#!/bin/bash
mkdir -p bin
javac -d bin -sourcepath src -cp "lib/mysql-connector-java-8.0.17.jar" src/com/chatroom/server/ServerExec.java src/com/chatroom/client/ClientExec.java
# Copy resource files to bin directory so they are in the classpath
cp res/*.png bin/
echo "Compilation complete."
