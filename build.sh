#!/bin/bash

# Script để build extension thành file .vsix cho Cursor

echo "🧛🏻‍♂️ Building Evondev Dracula Extension..."

# Kiểm tra xem vsce đã được cài chưa
if ! command -v vsce &> /dev/null; then
    echo "📦 Installing @vscode/vsce..."
    npm install -g @vscode/vsce
fi

# Build extension
echo "🔨 Building extension..."
vsce package

# Kiểm tra xem file .vsix đã được tạo chưa
if ls *.vsix 1> /dev/null 2>&1; then
    echo "✅ Build thành công!"
    echo "📦 File .vsix đã được tạo:"
    ls -lh *.vsix
    echo ""
    echo "📝 Để cài vào Cursor:"
    echo "   1. Mở Cursor"
    echo "   2. Nhấn Cmd+Shift+P để mở Command Palette"
    echo "   3. Gõ: Install from VSIX"
    echo "   4. Chọn Extensions: Install from VSIX..."
    echo "   5. Chọn file .vsix vừa build"
else
    echo "❌ Build thất bại!"
    exit 1
fi

