# Script để push tất cả code lên HoanThien repo
# Chạy script này trong thư mục G:\Documents\Hoàn thiện\Gameee-main

Write-Host "=== Pushing to HoanThien repository ===" -ForegroundColor Green

# Đảm bảo đang ở đúng thư mục
$currentDir = Get-Location
Write-Host "Current directory: $currentDir" -ForegroundColor Yellow

# Kiểm tra git repo
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
}

# Set remote
Write-Host "Setting remote to HoanThien..." -ForegroundColor Yellow
git remote remove origin 2>$null
git remote add origin https://github.com/BaoDuy-ux/HoanThien.git
git remote -v

# Add tất cả files bằng cách khác
Write-Host "`nAdding files..." -ForegroundColor Yellow

# Add từng folder/file quan trọng
$foldersToAdd = @(
    "Assets",
    "backend",
    "Packages",
    "ProjectSettings"
)

foreach ($folder in $foldersToAdd) {
    if (Test-Path $folder) {
        Write-Host "  Adding $folder..." -ForegroundColor Cyan
        Get-ChildItem -Path $folder -Recurse -File | ForEach-Object {
            git add $_.FullName 2>$null
        }
    }
}

# Add các file ở root
$rootFiles = @(
    ".gitignore",
    "MULTIPLAYER_SUMMARY.md",
    "HUONG_DAN_PUSH.md",
    "HUONG_DAN_SAU_KHI_CLONE.md",
    "RADMIN_TEST_GUIDE.md",
    "push-backend.ps1",
    "copy-backend-to-repo.ps1"
)

foreach ($file in $rootFiles) {
    if (Test-Path $file) {
        Write-Host "  Adding $file..." -ForegroundColor Cyan
        git add $file 2>$null
    }
}

# Kiểm tra status
Write-Host "`n=== Git Status ===" -ForegroundColor Yellow
git status --short | Select-Object -First 20

# Commit
Write-Host "`n=== Committing ===" -ForegroundColor Green
$commitMessage = @"
Initial commit: Add complete Gameee project with backend integration

- Unity game project with all assets and scripts
- ASP.NET Core backend server with SignalR
- REST API endpoints for authentication, farm, and chat
- MySQL database integration
- Multiplayer features (MultiplayerManager, SignalRManager)
- Complete project structure
"@

git commit -m $commitMessage

# Push
Write-Host "`n=== Pushing to GitHub ===" -ForegroundColor Green
git branch -M main
git push -u origin main --force

Write-Host "`n=== Done! ===" -ForegroundColor Green
Write-Host "Check your repository at: https://github.com/BaoDuy-ux/HoanThien" -ForegroundColor Cyan

