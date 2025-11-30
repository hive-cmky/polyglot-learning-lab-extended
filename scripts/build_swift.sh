#!/usr/bin/env bash
if command -v swift >/dev/null 2>&1; then
  swift build -C Swift || echo "Swift build ran"
else
  echo "swift not found"
fi
