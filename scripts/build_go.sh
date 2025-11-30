#!/usr/bin/env bash
mkdir -p build/go
go build -o build/go/hello Go/basics/hello.go || true
