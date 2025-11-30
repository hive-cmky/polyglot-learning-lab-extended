# PowerShell script to install recommended VS Code extensions for this workspace
# Usage: Open PowerShell, then run: .\scripts\install_vscode_extensions.ps1

$extensions = @(
    'ms-vscode.cpptools',
    'ms-vscode.cmake-tools',
    'ms-python.python',
    'vscjava.vscode-java-pack',
    'golang.go',
    'Dart-Code.dart-code',
    'Dart-Code.flutter',
    'rebornix.ruby',
    'matklad.rust-analyzer',
    'MathiasFranze.kotlin',
    'KhoaPham.vscode-swift-development-environment',
    'mtxr.sqltools',
    'dbaeumer.vscode-eslint',
    'esbenp.prettier-vscode',
    'pkief.material-icon-theme',
    'formulahendry.code-runner',
    'eamodio.gitlens'
)

if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Host "VS Code CLI 'code' not found. To install, open VS Code, press Ctrl+Shift+P, and run 'Shell Command: Install 'code' command in PATH'." -ForegroundColor Yellow
    exit 1
}

foreach ($ext in $extensions) {
    Write-Host "Installing $ext ..."
    code --install-extension $ext --force
}

Write-Host "Extension install attempts complete. Check VS Code > Extensions for any failures." -ForegroundColor Green
