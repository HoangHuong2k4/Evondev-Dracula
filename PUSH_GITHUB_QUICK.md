# Quick Guide - Push lên GitHub 🚀

## Cách nhanh nhất

### 1. Tạo repository trên GitHub
- Vào https://github.com/new
- Đặt tên repo (ví dụ: `evondev-dracula-cursor`)
- Click **Create repository**

### 2. Chạy script tự động
```bash
cd /Users/huong/Downloads/evondev-dracula-master
./setup-github.sh
```

Script sẽ hỏi bạn:
- Commit message (hoặc Enter để dùng mặc định)
- GitHub repository URL
- Có muốn push ngay không

### 3. Hoặc làm thủ công

```bash
# Khởi tạo git
git init
git add .
git commit -m "Initial commit: Evondev Dracula theme with Cursor support"

# Kết nối với GitHub (thay URL bằng repo của bạn)
git remote add origin https://github.com/<username>/<repo-name>.git

# Push lên GitHub
git branch -M main
git push -u origin main
```

## Lần push tiếp theo

```bash
git add .
git commit -m "Update: mô tả thay đổi"
git push
```

---

📖 Xem hướng dẫn chi tiết: [GITHUB_SETUP.md](./GITHUB_SETUP.md)

