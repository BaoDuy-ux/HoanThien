# Multiplayer Features Summary

## ✅ Project có phần Multiplayer

### 1. **Backend Server (ASP.NET Core)**
- **Location**: `backend/`
- **Features**:
  - SignalR Hub (`/gamehub`) cho real-time communication
  - REST API endpoints cho authentication, farm, chat
  - MySQL database integration
  - CORS enabled cho Unity client

### 2. **Unity Client Scripts**

#### **MultiplayerManager.cs**
- **Location**: `Assets/Script/MultiplayerManager.cs`
- **Chức năng**:
  - Quản lý hiển thị players khác trong game
  - Sync vị trí player với server
  - Spawn/remove other players
  - Update vị trí players khác mỗi 1 giây
  - Gửi vị trí local player mỗi 0.5 giây

#### **SignalRManager.cs**
- **Location**: `Assets/Script/SignalRManager.cs`
- **Chức năng**:
  - Quản lý kết nối SignalR (hiện tại dùng HTTP API)
  - Gửi/nhận chat messages
  - Lấy danh sách users online
  - Quản lý user info (userId, username)

### 3. **API Endpoints**

#### Authentication
- `POST /api/auth/register` - Đăng ký
- `POST /api/auth/login` - Đăng nhập

#### Farm
- `GET /api/farm/{userId}` - Lấy thông tin farm
- `POST /api/farm/items/save` - Lưu farm items
- `GET /api/farm/items/{userId}` - Lấy farm items
- `POST /api/farm/position/save` - Lưu vị trí player
- `GET /api/farm/position/{userId}` - Lấy vị trí player
- `POST /api/farm/resources/update` - Cập nhật coins/gems
- `POST /api/farm/inventory/save` - Lưu inventory seeds
- `GET /api/farm/inventory/{userId}` - Lấy inventory seeds

#### Chat
- `POST /api/chat/send` - Gửi tin nhắn
- `GET /api/chat/history` - Lấy lịch sử chat
- `GET /api/chat/online-users` - Lấy danh sách users online

### 4. **SignalR Hub Methods**

- `SendChatMessage(username, message)` - Gửi chat message
- `UpdatePlayerPosition(userId, x, y)` - Cập nhật vị trí player
- `JoinRoom(roomName)` - Tham gia room/scene
- `LeaveRoom(roomName)` - Rời room/scene

### 5. **Database Schema**

- `users` - Thông tin users (có position_x, position_y)
- `farms` - Thông tin farm của mỗi user
- `farm_items` - Items trong farm (cây trồng, etc.)
- `chat_messages` - Lịch sử chat
- `inventory_seeds` - Inventory seeds của user

## 📝 Notes

- Backend server chạy tại `http://localhost:5000`
- Unity client kết nối qua HTTP REST API và SignalR
- Multiplayer features đã được implement nhưng cần test kỹ hơn
- Cần đảm bảo MySQL database đã được setup và chạy script `database.sql`

