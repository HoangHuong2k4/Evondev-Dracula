#!/bin/bash

# Script push code lên GitHub

echo "🚀 Push code lên GitHub"
echo ""

cd /Users/huong/Downloads/evondev-dracula-master || exit 1

# Kiểm tra git
if ! command -v git &> /dev/null; then
    echo "❌ Git chưa được cài đặt!"
    exit 1
fi

# Khởi tạo git nếu chưa có
if [ ! -d ".git" ]; then
    echo "📦 Khởi tạo Git repository..."
    git init
    echo "✅ Đã khởi tạo Git repository"
fi

# Add files
echo ""
echo "📝 Đang thêm files vào staging..."
git add .

# Commit
echo ""
echo "💾 Đang commit..."
git commit -m "Initial commit: Evondev Dracula theme with Cursor support" || {
    echo "⚠️  Không có thay đổi nào để commit"
}

# Kiểm tra remote
echo ""
echo "🔗 Kiểm tra remote repository..."
if git remote | grep -q "origin"; then
    echo "✅ Remote 'origin' đã tồn tại:"
    git remote -v
    echo ""
    read -p "Bạn có muốn thay đổi remote URL? (y/n): " change_remote
    if [ "$change_remote" = "y" ]; then
        read -p "Nhập GitHub repository URL (ví dụ: git@github.com:HoangHuong2k4/repo-name.git): " repo_url
        if [ -n "$repo_url" ]; then
            git remote set-url origin "$repo_url"
            echo "✅ Đã cập nhật remote URL"
        fi
    fi
else
    echo "❌ Chưa có remote repository"
    echo ""
    read -p "Nhập GitHub repository URL (ví dụ: git@github.com:HoangHuong2k4/repo-name.git): " repo_url
    if [ -n "$repo_url" ]; then
        git remote add origin "$repo_url"
        echo "✅ Đã thêm remote repository"
    else
        echo "⚠️  Bạn cần tạo repository trên GitHub trước!"
        echo ""
        echo "📋 Các bước tiếp theo:"
        echo "   1. Vào https://github.com/new"
        echo "   2. Tạo repository mới (ví dụ: evondev-dracula-cursor)"
        echo "   3. Chạy lại script này và nhập URL repository"
        exit 1
    fi
fi

# Push
echo ""
echo "📤 Đang push lên GitHub..."
current_branch=$(git branch --show-current 2>/dev/null || echo "main")

if [ -z "$current_branch" ] || [ "$current_branch" = "" ]; then
    git branch -M main
    current_branch="main"
fi

echo "Đang push lên branch: $current_branch"
git push -u origin "$current_branch"

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Push thành công! 🎉"
    echo ""
    echo "🔗 Xem repository tại:"
    git remote get-url origin | sed 's/\.git$//' | sed 's/git@github\.com:/https:\/\/github.com\//'
else
    echo ""
    echo "❌ Push thất bại!"
    echo ""
    echo "💡 Có thể do:"
    echo "   - Repository chưa được tạo trên GitHub"
    echo "   - URL remote không đúng"
    echo "   - Chưa có quyền truy cập"
    echo ""
    echo "📋 Kiểm tra:"
    echo "   1. Repository đã được tạo trên GitHub chưa?"
    echo "   2. URL remote đúng chưa? (git remote -v)"
    echo "   3. SSH key đã được thêm vào GitHub chưa?"
fi

