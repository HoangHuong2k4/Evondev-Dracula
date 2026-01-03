#!/bin/bash
echo "🧛🏻‍♂️ Hướng dẫn Build Extension"
echo ""
echo "Bước 1: Kiểm tra npm"
if command -v npm &> /dev/null; then
    echo "✅ npm đã được cài: $(npm --version)"
    echo ""
    echo "Bước 2: Cài vsce (nếu chưa có)"
    if ! command -v vsce &> /dev/null; then
        echo "📦 Đang cài vsce..."
        npm install -g @vscode/vsce
    else
        echo "✅ vsce đã được cài"
    fi
    echo ""
    echo "Bước 3: Build extension"
    npm run package
    echo ""
    if ls *.vsix 1> /dev/null 2>&1; then
        echo "✅ Build thành công!"
        echo "📦 File .vsix:"
        ls -lh *.vsix
    fi
else
    echo "❌ npm chưa được cài!"
    echo ""
    echo "Hãy cài Node.js trước:"
    echo "  brew install node"
    echo "  hoặc tải từ: https://nodejs.org/"
fi
