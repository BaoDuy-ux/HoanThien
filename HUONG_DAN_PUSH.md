# Hướng dẫn Push Backend lên GitHub

## Vấn đề
Do lỗi encoding với đường dẫn có ký tự đặc biệt ("Hoàn thiện"), git không thể tự động add file.

## Giải pháp

### Cách 1: Dùng Git Bash hoặc Command Prompt

1. Mở **Git Bash** hoặc **Command Prompt** (không dùng PowerShell)

2. Di chuyển vào thư mục project:
```bash
cd "G:\Documents\Hoàn thiện\Gameee-main"
```

3. Kiểm tra branch hiện tại:
```bash
git branch
```

4. Add các file backend:
```bash
git add backend/
git add .gitignore
git add MULTIPLAYER_SUMMARY.md
git add push-backend.ps1
```

5. Kiểm tra status:
```bash
git status
```

6. Commit:
```bash
git commit -m "Add backend integration and multiplayer features"
```

7. Push lên GitHub:
```bash
git push -u origin backend-integration
```

### Cách 2: Dùng GitHub Desktop

1. Mở **GitHub Desktop**
2. Chọn repository: `BaoDuy-ux/Gameee`
3. Chọn branch: `backend-integration`
4. Bạn sẽ thấy các file chưa được commit
5. Chọn tất cả file trong folder `backend/`
6. Thêm commit message: "Add backend integration and multiplayer features"
7. Click **Commit to backend-integration**
8. Click **Push origin** để push lên GitHub

### Cách 3: Dùng Visual Studio Code

1. Mở project trong **VS Code**
2. Mở **Source Control** (Ctrl+Shift+G)
3. Bạn sẽ thấy các file thay đổi
4. Stage tất cả file trong `backend/`
5. Nhập commit message
6. Click **Commit**
7. Click **Sync Changes** hoặc **Push**

## Kiểm tra sau khi push

Sau khi push thành công, kiểm tra trên GitHub:
- Vào: https://github.com/BaoDuy-ux/Gameee
- Chọn branch: `backend-integration`
- Bạn sẽ thấy folder `backend/` với tất cả các file

## Files cần push

- `backend/Program.cs`
- `backend/DatabaseHelper.cs`
- `backend/MyGardenServer.csproj`
- `backend/README.md`
- `backend/database.sql`
- `backend/fix_database.sql`
- `backend/update_database.sql`
- `backend/test-api.ps1`
- `backend/Controllers/AuthController.cs`
- `backend/Controllers/ChatController.cs`
- `backend/Controllers/FarmController.cs`
- `.gitignore` (đã update)
- `MULTIPLAYER_SUMMARY.md`

