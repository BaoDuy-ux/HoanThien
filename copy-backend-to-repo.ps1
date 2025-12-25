# Script để copy backend từ Gameee-main vào repo Gameee đã clone
# Chạy script này trong thư mục G:\Documents\Hoàn thiện\

Write-Host "=== Copying backend to cloned repo ===" -ForegroundColor Green

$sourceDir = "G:\Documents\Hoàn thiện\Gameee-main\backend"
$targetDir = "G:\Documents\Hoàn thiện\Gameee\backend"

# Kiểm tra thư mục nguồn
if (-not (Test-Path $sourceDir)) {
    Write-Host "ERROR: Không tìm thấy thư mục nguồn: $sourceDir" -ForegroundColor Red
    exit 1
}

# Kiểm tra thư mục đích
if (-not (Test-Path "G:\Documents\Hoàn thiện\Gameee")) {
    Write-Host "ERROR: Không tìm thấy thư mục Gameee đã clone!" -ForegroundColor Red
    Write-Host "Hãy đảm bảo bạn đã clone repo vào: G:\Documents\Hoàn thiện\Gameee" -ForegroundColor Yellow
    exit 1
}

# Copy backend folder
Write-Host "Copying backend folder..." -ForegroundColor Yellow
Copy-Item -Path $sourceDir -Destination $targetDir -Recurse -Force

# Copy các file khác
Write-Host "Copying other files..." -ForegroundColor Yellow
$filesToCopy = @(
    "MULTIPLAYER_SUMMARY.md",
    "HUONG_DAN_PUSH.md"
)

foreach ($file in $filesToCopy) {
    $sourceFile = "G:\Documents\Hoàn thiện\Gameee-main\$file"
    $targetFile = "G:\Documents\Hoàn thiện\Gameee\$file"
    if (Test-Path $sourceFile) {
        Copy-Item -Path $sourceFile -Destination $targetFile -Force
        Write-Host "  - Copied $file" -ForegroundColor Green
    }
}

# Copy .gitignore nếu có thay đổi
$sourceGitignore = "G:\Documents\Hoàn thiện\Gameee-main\.gitignore"
$targetGitignore = "G:\Documents\Hoàn thiện\Gameee\.gitignore"
if (Test-Path $sourceGitignore) {
    Copy-Item -Path $sourceGitignore -Destination $targetGitignore -Force
    Write-Host "  - Updated .gitignore" -ForegroundColor Green
}

Write-Host "`n=== Done! ===" -ForegroundColor Green
Write-Host "Bây giờ vào thư mục Gameee và chạy:" -ForegroundColor Yellow
Write-Host "  cd G:\Documents\Hoàn thiện\Gameee" -ForegroundColor Cyan
Write-Host "  git checkout -b backend-integration" -ForegroundColor Cyan
Write-Host "  git add backend/" -ForegroundColor Cyan
Write-Host "  git add MULTIPLAYER_SUMMARY.md" -ForegroundColor Cyan
Write-Host "  git commit -m 'Add backend integration'" -ForegroundColor Cyan
Write-Host "  git push -u origin backend-integration" -ForegroundColor Cyan

