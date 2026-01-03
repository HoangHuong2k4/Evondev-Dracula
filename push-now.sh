#!/bin/bash

# Script push code lên GitHub - Evondev-Dracula

cd /Users/huong/Downloads/evondev-dracula-master || exit 1

echo "🚀 Push code lên GitHub: Evondev-Dracula"
echo ""

# Khởi tạo git nếu chưa có
if [ ! -d ".git" ]; then
    echo "📦 Khởi tạo Git repository..."
    git init
fi

# Add files
echo "📝 Đang thêm files vào staging..."
git add .

# Commit
echo "💾 Đang commit..."
git commit -m "Initial commit: Evondev Dracula theme with Cursor support" || {
    echo "⚠️  Không có thay đổi nào để commit (có thể đã commit rồi)"
}

# Kiểm tra và thêm remote
if git remote | grep -q "origin"; then
    echo "✅ Remote 'origin' đã tồn tại"
    git remote set-url origin https://github.com/HoangHuong2k4/Evondev-Dracula.git
    echo "✅ Đã cập nhật remote URL"
else
    echo "🔗 Đang thêm remote repository..."
    git remote add origin https://github.com/HoangHuong2k4/Evondev-Dracula.git
    echo "✅ Đã thêm remote repository"
fi

# Đổi branch thành main
git branch -M main

# Push
echo ""
echo "📤 Đang push lên GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Push thành công! 🎉"
    echo ""
    echo "🔗 Xem repository tại:"
    echo "   https://github.com/HoangHuong2k4/Evondev-Dracula"
else
    echo ""
    echo "❌ Push thất bại!"
    echo ""
    echo "💡 Có thể do:"
    echo "   - Chưa đăng nhập GitHub (dùng Personal Access Token)"
    echo "   - Repository chưa được tạo"
    echo ""
    echo "📋 Thử dùng SSH thay vì HTTPS:"
    echo "   git remote set-url origin git@github.com:HoangHuong2k4/Evondev-Dracula.git"
    echo "   git push -u origin main"
fi

