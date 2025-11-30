#!/usr/bin/env bash
mkdir -p build/java
javac Java/basics/Hello.java -d build/java
echo "Java build OK"
