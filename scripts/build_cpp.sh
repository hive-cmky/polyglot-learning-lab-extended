#!/usr/bin/env bash
mkdir -p build/cpp
g++ Cpp/basics/hello.cpp -o build/cpp/hello
echo "C++ build OK"
