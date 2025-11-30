#!/usr/bin/env bash
set -e
./scripts/build_c.sh
./scripts/build_cpp.sh
./scripts/build_java.sh
./scripts/build_python.sh
./scripts/build_js.sh
./scripts/build_dart.sh
./scripts/build_go.sh
./scripts/build_ruby.sh
./scripts/build_rust.sh || true
./scripts/build_kotlin.sh || true
./scripts/build_swift.sh || true

echo "Build complete"
