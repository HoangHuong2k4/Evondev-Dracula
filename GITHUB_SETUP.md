# Hướng dẫn kết nối và Push lên GitHub 🚀

## Bước 1: Tạo repository trên GitHub

1. Đăng nhập vào [GitHub](https://github.com)
2. Click vào dấu **+** ở góc trên bên phải → **New repository**
3. Đặt tên repository (ví dụ: `evondev-dracula-cursor`)
4. Chọn **Public** hoặc **Private**
5. **KHÔNG** tích vào "Initialize with README" (vì đã có code sẵn)
6. Click **Create repository**

## Bước 2: Chạy script tự động (Khuyến nghị)

```bash
cd /Users/huong/Downloads/evondev-dracula-master
chmod +x setup-github.sh
./setup-github.sh
```

Script sẽ tự động:
- Khởi tạo git repository (nếu chưa có)
- Add tất cả files
- Commit code
- Kết nối với GitHub
- Push code lên

## Bước 3: Hoặc làm thủ công

### 3.1. Khởi tạo Git repository

```bash
cd /Users/huong/Downloads/evondev-dracula-master
git init
```

### 3.2. Thêm files vào staging

```bash
git add .
```

### 3.3. Commit code

```bash
git commit -m "Initial commit: Evondev Dracula theme with Cursor support"
```

### 3.4. Kết nối với GitHub repository

Thay `<your-username>` và `<your-repo-name>` bằng thông tin của bạn:

```bash
# Nếu dùng HTTPS
git remote add origin https://github.com/<your-username>/<your-repo-name>.git

# Hoặc nếu dùng SSH (nếu đã setup SSH key)
git remote add origin git@github.com:<your-username>/<your-repo-name>.git
```

**Ví dụ:**
```bash
git remote add origin https://github.com/huong/evondev-dracula-cursor.git
```

### 3.5. Đổi tên branch thành main (nếu cần)

```bash
git branch -M main
```

### 3.6. Push code lên GitHub

```bash
git push -u origin main
```

Nếu lần đầu push, GitHub có thể yêu cầu đăng nhập:
- Nhập username và password (hoặc Personal Access Token)
- Hoặc dùng GitHub CLI: `gh auth login`

## Bước 4: Kiểm tra trên GitHub

Vào repository trên GitHub để xem code đã được push thành công.

## Các lệnh hữu ích

### Xem trạng thái
```bash
git status
```

### Xem remote
```bash
git remote -v
```

### Thay đổi remote URL
```bash
git remote set-url origin <new-url>
```

### Push lần sau (sau khi đã push lần đầu)
```bash
git add .
git commit -m "Update: mô tả thay đổi"
git push
```

## Troubleshooting

### Lỗi: "remote origin already exists"
```bash
# Xóa remote cũ
git remote remove origin

# Thêm lại
git remote add origin <your-github-repo-url>
```

### Lỗi: "Authentication failed"
- Dùng Personal Access Token thay vì password
- Tạo token: GitHub → Settings → Developer settings → Personal access tokens → Generate new token
- Hoặc dùng GitHub CLI: `gh auth login`

### Lỗi: "Permission denied"
- Kiểm tra bạn có quyền truy cập repository
- Kiểm tra URL repository đúng chưa

### Lỗi: "Updates were rejected"
```bash
# Pull code mới nhất trước
git pull origin main --allow-unrelated-histories

# Sau đó push lại
git push -u origin main
```

## Tạo GitHub Release (Tùy chọn)

Sau khi push code, bạn có thể tạo Release để người khác download file `.vsix`:

1. Vào repository trên GitHub
2. Click **Releases** → **Create a new release**
3. Chọn tag version (ví dụ: `v0.2.88`)
4. Upload file `.vsix` vào release
5. Publish release

