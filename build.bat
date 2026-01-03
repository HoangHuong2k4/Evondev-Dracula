@echo off
REM Script để build extension thành file .vsix cho Cursor (Windows)

echo 🧛🏻‍♂️ Building Evondev Dracula Extension...

REM Kiểm tra xem vsce đã được cài chưa
where vsce >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo 📦 Installing @vscode/vsce...
    npm install -g @vscode/vsce
)

REM Build extension
echo 🔨 Building extension...
vsce package

REM Kiểm tra xem file .vsix đã được tạo chưa
if exist *.vsix (
    echo ✅ Build thành công!
    echo 📦 File .vsix đã được tạo:
    dir *.vsix
    echo.
    echo 📝 Để cài vào Cursor:
    echo    1. Mở Cursor
    echo    2. Nhấn Ctrl+Shift+P để mở Command Palette
    echo    3. Gõ: Install from VSIX
    echo    4. Chọn Extensions: Install from VSIX...
    echo    5. Chọn file .vsix vừa build
) else (
    echo ❌ Build thất bại!
    exit /b 1
)

