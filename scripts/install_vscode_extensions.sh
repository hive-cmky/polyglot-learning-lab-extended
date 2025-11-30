#!/usr/bin/env bash
# Bash script to install recommended VS Code extensions.
# Usage: bash scripts/install_vscode_extensions.sh

EXTENSIONS=(
  "ms-vscode.cpptools"
  "ms-vscode.cmake-tools"
  "ms-python.python"
  "vscjava.vscode-java-pack"
  "golang.go"
  "Dart-Code.dart-code"
  "Dart-Code.flutter"
  "rebornix.ruby"
  "matklad.rust-analyzer"
  "MathiasFranze.kotlin"
  "KhoaPham.vscode-swift-development-environment"
  "mtxr.sqltools"
  "dbaeumer.vscode-eslint"
  "esbenp.prettier-vscode"
  "pkief.material-icon-theme"
  "formulahendry.code-runner"
  "eamodio.gitlens"
)

if ! command -v code >/dev/null 2>&1; then
  echo "VS Code CLI 'code' not found. In VS Code run 'Shell Command: Install 'code' command in PATH' (or use the appropriate package manager)." >&2
  exit 1
fi

for ext in "${EXTENSIONS[@]}"; do
  echo "Installing $ext"
  code --install-extension "$ext" --force
done

echo "Extension install attempts complete. Check VS Code > Extensions for any failures."