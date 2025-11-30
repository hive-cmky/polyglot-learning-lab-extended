#!/usr/bin/env bash
mkdir -p build/c
gcc C/basics/hello.c -o build/c/hello
echo "C build OK"
