# Setup environment script (PowerShell)
# Usage: Open PowerShell as Administrator in project root and run: .\scripts\setup-environment.ps1

Write-Host "== Setup Project Environment =="

# Check Node
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  Write-Host "Node not found - please install Node.js v18+ from https://nodejs.org/"
  exit 1
}

# Install pnpm if missing
if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
  Write-Host "pnpm not found. Installing pnpm globally via npm..."
  npm i -g pnpm
}

Write-Host "Installing dependencies (pnpm install)..."
pnpm install

Write-Host "Running TypeScript check..."
pnpm run check

Write-Host "Done. To start development run: pnpm run dev"
