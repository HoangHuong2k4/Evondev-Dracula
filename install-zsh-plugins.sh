#!/bin/bash

# Script cài đặt Zsh plugins

echo "🔌 Đang cài đặt Zsh plugins..."
echo ""

# Kiểm tra brew
if ! command -v brew &> /dev/null; then
    if [ -f "/opt/homebrew/bin/brew" ]; then
        export PATH="/opt/homebrew/bin:$PATH"
    else
        echo "❌ Homebrew chưa được cài đặt!"
        echo "Cài Homebrew: /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
        exit 1
    fi
fi

echo "✅ Homebrew: $(brew --version | head -1)"
echo ""

# Cài zsh-autosuggestions
echo "📦 Đang cài zsh-autosuggestions..."
brew install zsh-autosuggestions

# Cài zsh-syntax-highlighting
echo ""
echo "📦 Đang cài zsh-syntax-highlighting..."
brew install zsh-syntax-highlighting

# Cài starship
echo ""
echo "📦 Đang cài starship..."
brew install starship

echo ""
echo "✅ Đã cài đặt xong tất cả plugins!"
echo ""
echo "🔄 Để áp dụng thay đổi, hãy chạy lệnh sau trong terminal zsh:"
echo "   source ~/.zshrc"
echo ""
echo "   Hoặc đơn giản là mở terminal mới!"
echo ""
echo "🎉 Hoàn tất! Các plugin đã sẵn sàng sử dụng."
echo ""
echo "💡 Các tính năng mới:"
echo "   - zsh-autosuggestions: Gợi ý lệnh tự động (nhấn → để chấp nhận)"
echo "   - zsh-syntax-highlighting: Highlight cú pháp lệnh"
echo "   - starship: Prompt đẹp và nhanh"

