#!/bin/bash

# Script để kết nối và push code lên GitHub

echo "🚀 Thiết lập Git và kết nối với GitHub"
echo ""

# Kiểm tra git
if ! command -v git &> /dev/null; then
    echo "❌ Git chưa được cài đặt!"
    echo "Hãy cài Git: brew install git"
    exit 1
fi

echo "✅ Git đã được cài: $(git --version)"
echo ""

# Kiểm tra xem đã có git repo chưa
if [ -d ".git" ]; then
    echo "📦 Git repository đã tồn tại"
    git status
else
    echo "📦 Khởi tạo Git repository..."
    git init
    echo "✅ Đã khởi tạo Git repository"
fi

echo ""
echo "📝 Đang thêm files vào staging..."
git add .

echo ""
echo "💾 Đang commit..."
read -p "Nhập commit message (hoặc Enter để dùng mặc định): " commit_msg
if [ -z "$commit_msg" ]; then
    commit_msg="Update: Evondev Dracula theme with Cursor support"
fi

git commit -m "$commit_msg"
echo "✅ Đã commit thành công!"
echo ""

# Kiểm tra remote
echo "🔗 Kiểm tra remote repository..."
if git remote | grep -q "origin"; then
    echo "✅ Remote 'origin' đã tồn tại:"
    git remote -v
    echo ""
    read -p "Bạn có muốn thay đổi remote URL? (y/n): " change_remote
    if [ "$change_remote" = "y" ]; then
        read -p "Nhập GitHub repository URL (ví dụ: https://github.com/username/repo.git): " repo_url
        git remote set-url origin "$repo_url"
        echo "✅ Đã cập nhật remote URL"
    fi
else
    echo "❌ Chưa có remote repository"
    echo ""
    read -p "Nhập GitHub repository URL (ví dụ: https://github.com/username/repo.git): " repo_url
    if [ -n "$repo_url" ]; then
        git remote add origin "$repo_url"
        echo "✅ Đã thêm remote repository"
    else
        echo "⚠️  Bạn có thể thêm remote sau bằng lệnh:"
        echo "   git remote add origin <your-github-repo-url>"
    fi
fi

echo ""
echo "📤 Đang push lên GitHub..."
read -p "Bạn có muốn push ngay bây giờ? (y/n): " push_now
if [ "$push_now" = "y" ]; then
    # Kiểm tra branch
    current_branch=$(git branch --show-current 2>/dev/null || echo "main")
    if [ -z "$current_branch" ]; then
        git branch -M main
        current_branch="main"
    fi
    
    echo "Đang push lên branch: $current_branch"
    git push -u origin "$current_branch"
    
    if [ $? -eq 0 ]; then
        echo "✅ Push thành công!"
    else
        echo "❌ Push thất bại. Có thể cần:"
        echo "   1. Kiểm tra kết nối internet"
        echo "   2. Kiểm tra quyền truy cập GitHub"
        echo "   3. Đăng nhập GitHub: gh auth login"
    fi
else
    echo "📋 Các lệnh để push thủ công:"
    echo "   git push -u origin main"
    echo "   (hoặc git push -u origin master nếu dùng branch master)"
fi

echo ""
echo "✨ Hoàn tất!"

