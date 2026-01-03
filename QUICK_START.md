# Quick Start Guide - Cài Extension cho Cursor 🚀

## Bước nhanh nhất để cài extension

### 1. Build extension
```bash
npm install
npm run package
```

### 2. Cài vào Cursor
1. Mở Cursor
2. Nhấn `Cmd+Shift+P` (Mac) hoặc `Ctrl+Shift+P` (Windows) để mở Command Palette
3. Gõ: `Install from VSIX` và chọn **Extensions: Install from VSIX...**
4. Chọn file `.vsix` vừa build
5. Reload Cursor (`Cmd+R` / `Ctrl+R`)
6. Chọn theme: **Settings** > **Color Theme**

## Hoặc dùng script tự động

```bash
# Mac/Linux
./build.sh

# Windows
build.bat
```

Sau đó làm theo bước 2 ở trên.

## Push lên GitHub

```bash
# Build extension
npm run package

# Commit và push
git add .
git commit -m "Update extension"
git push
```

## Publish lên Marketplace

```bash
npm run publish
```

Sau khi publish, extension sẽ tự động có sẵn trên Cursor thông qua VS Code Marketplace.

---

📖 Xem hướng dẫn chi tiết: [INSTALL_CURSOR.md](./INSTALL_CURSOR.md)

