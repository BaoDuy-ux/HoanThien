# Hướng dẫn sau khi clone repo

## Tình huống hiện tại

Bạn đã clone repo từ GitHub vào thư mục `Gameee` (cùng cấp với `Gameee-main`). 
Backend code hiện đang ở trong `Gameee-main\backend` và cần được copy vào repo đã clone.

## Các bước thực hiện

### Bước 1: Copy backend vào repo đã clone

**Cách 1: Dùng script tự động**
```powershell
# Chạy script copy-backend-to-repo.ps1
cd "G:\Documents\Hoàn thiện"
.\copy-backend-to-repo.ps1
```

**Cách 2: Copy thủ công**
```powershell
# Copy toàn bộ folder backend
Copy-Item -Path "G:\Documents\Hoàn thiện\Gameee-main\backend" -Destination "G:\Documents\Hoàn thiện\Gameee\backend" -Recurse -Force

# Copy các file khác
Copy-Item -Path "G:\Documents\Hoàn thiện\Gameee-main\MULTIPLAYER_SUMMARY.md" -Destination "G:\Documents\Hoàn thiện\Gameee\MULTIPLAYER_SUMMARY.md" -Force
Copy-Item -Path "G:\Documents\Hoàn thiện\Gameee-main\.gitignore" -Destination "G:\Documents\Hoàn thiện\Gameee\.gitignore" -Force
```

### Bước 2: Vào thư mục repo đã clone

```bash
cd "G:\Documents\Hoàn thiện\Gameee"
```

### Bước 3: Tạo branch mới (nếu chưa có)

```bash
git checkout -b backend-integration
```

Hoặc nếu branch đã tồn tại trên remote:
```bash
git checkout -b backend-integration origin/backend-integration
```

### Bước 4: Add và commit backend

```bash
# Add backend folder
git add backend/

# Add các file khác
git add MULTIPLAYER_SUMMARY.md
git add .gitignore

# Kiểm tra status
git status

# Commit
git commit -m "Add backend integration and multiplayer features

- Added ASP.NET Core backend server
- Added SignalR Hub for real-time communication  
- Added REST API endpoints for auth, farm, and chat
- Added MySQL database integration
- Added multiplayer features summary"
```

### Bước 5: Push lên GitHub

```bash
git push -u origin backend-integration
```

## Kiểm tra kết quả

Sau khi push thành công:
1. Vào https://github.com/BaoDuy-ux/Gameee
2. Chọn branch `backend-integration`
3. Bạn sẽ thấy folder `backend/` với tất cả các file

## Lưu ý

- Nếu branch `backend-integration` đã tồn tại trên GitHub, bạn có thể cần pull trước:
  ```bash
  git pull origin backend-integration
  ```

- Nếu có conflict, giải quyết conflict rồi commit lại

