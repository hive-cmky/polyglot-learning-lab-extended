#!/usr/bin/env bash
if command -v cargo >/dev/null 2>&1; then
  (cd Rust && cargo build) || true
else
  echo "cargo not found"
fi
