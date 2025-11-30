#!/usr/bin/env bash
dart compile exe Dart/basics/hello.dart -o build/dart/hello || echo "Dart compile not available"
