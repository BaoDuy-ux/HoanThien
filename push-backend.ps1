# Script để push backend lên GitHub
# Chạy script này trong thư mục project

Write-Host "=== Adding backend files to git ===" -ForegroundColor Green

# Add backend folder
git add backend/Program.cs
git add backend/DatabaseHelper.cs
git add backend/MyGardenServer.csproj
git add backend/README.md
git add backend/database.sql
git add backend/fix_database.sql
git add backend/update_database.sql
git add backend/test-api.ps1
git add backend/Controllers/AuthController.cs
git add backend/Controllers/ChatController.cs
git add backend/Controllers/FarmController.cs

# Add other files
git add .gitignore
if (Test-Path "MULTIPLAYER_SUMMARY.md") {
    git add MULTIPLAYER_SUMMARY.md
}

Write-Host "`n=== Checking status ===" -ForegroundColor Yellow
git status --short

Write-Host "`n=== Committing changes ===" -ForegroundColor Green
git commit -m "Add backend integration and multiplayer features

- Added ASP.NET Core backend server
- Added SignalR Hub for real-time communication
- Added REST API endpoints for auth, farm, and chat
- Added MySQL database integration
- Updated .gitignore to allow backend .csproj files
- Added multiplayer features summary"

Write-Host "`n=== Pushing to GitHub ===" -ForegroundColor Green
git push -u origin backend-integration

Write-Host "`n=== Done! ===" -ForegroundColor Green

