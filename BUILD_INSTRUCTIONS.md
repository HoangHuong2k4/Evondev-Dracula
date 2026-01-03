# Hướng dẫn Build Extension trên Mac 🍎

## Bước 1: Kiểm tra Node.js và npm

Mở Terminal và chạy:
```bash
node --version
npm --version
```

Nếu chưa có, cài Node.js:
```bash
# Dùng Homebrew (khuyến nghị)
brew install node

# Hoặc tải từ nodejs.org
# https://nodejs.org/
```

## Bước 2: Cài vsce (VS Code Extension Manager)

```bash
npm install -g @vscode/vsce
```

## Bước 3: Build Extension

Vào thư mục project và chạy:

```bash
cd /Users/huong/Downloads/evondev-dracula-master

# Cài dependencies (nếu có)
npm install

# Build extension
npm run package
```

Hoặc dùng script tự động:
```bash
./build.sh
```

## Bước 4: Kiểm tra file .vsix

Sau khi build thành công, bạn sẽ thấy file `.vsix` trong thư mục:
```bash
ls -lh *.vsix
```

File sẽ có tên dạng: `dracula-high-contrast-0.2.88.vsix`

## Bước 5: Cài vào Cursor

**Cách đơn giản nhất - Dùng Command Palette:**

1. Mở Cursor
2. Nhấn `Cmd+Shift+P` để mở Command Palette
3. Gõ: `Install from VSIX` (không cần gõ đầy đủ)
4. Chọn **Extensions: Install from VSIX...**
5. Chọn file `.vsix` vừa build từ file picker
6. Reload Cursor (`Cmd+R`)
7. Chọn theme: **Settings** > **Color Theme**

**Lưu ý:** Nếu không thấy option "Install from VSIX" trong menu Extensions, hãy dùng Command Palette như trên - cách này luôn hoạt động!

---

## Troubleshooting

### Lỗi: "npm: command not found"
- Cài Node.js: `brew install node`
- Hoặc tải từ: https://nodejs.org/

### Lỗi: "vsce: command not found"
- Cài vsce: `npm install -g @vscode/vsce`

### Lỗi: "Permission denied" khi chạy build.sh
- Cho quyền thực thi: `chmod +x build.sh`

