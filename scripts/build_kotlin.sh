#!/usr/bin/env bash
if command -v kotlinc >/dev/null 2>&1; then
  mkdir -p build/kotlin
  kotlinc Kotlin -d build/kotlin/kotlin.jar || true
else
  echo "kotlinc not found"
fi
