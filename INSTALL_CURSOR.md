# Hướng dẫn cài đặt Extension cho Cursor 🎨

Extension này hoàn toàn tương thích với Cursor vì Cursor sử dụng cùng engine với VS Code.

## Cách 1: Cài từ file VSIX (Khuyến nghị) ⭐

### Bước 1: Build extension thành file VSIX

**Cách 1: Dùng npm script (Khuyến nghị)**
```bash
# Cài dependencies
npm install

# Build extension
npm run package
```

**Cách 2: Dùng script tự động**
```bash
# Mac/Linux
./build.sh

# Windows
build.bat
```

**Cách 3: Dùng vsce trực tiếp**
```bash
npm install -g @vscode/vsce
vsce package
```

File `.vsix` sẽ được tạo ra trong thư mục hiện tại (ví dụ: `dracula-high-contrast-0.2.88.vsix`)

### Bước 2: Cài vào Cursor

**Cách A: Dùng Command Palette (Khuyến nghị - Dễ nhất) ⭐**

1. Mở Cursor
2. Nhấn `Cmd+Shift+P` (Mac) hoặc `Ctrl+Shift+P` (Windows/Linux) để mở Command Palette
3. Gõ: `Install from VSIX` hoặc `Extensions: Install from VSIX...`
4. Chọn command **Extensions: Install from VSIX...**
5. Chọn file `.vsix` vừa build từ file picker
6. Reload Cursor (hoặc nhấn `Cmd+R` / `Ctrl+R`)
7. Vào **Settings** > **Color Theme** > Chọn theme bạn muốn

**Cách B: Dùng menu Extensions (Nếu có)**

1. Mở Cursor
2. Nhấn `Cmd+Shift+X` (Mac) hoặc `Ctrl+Shift+X` (Windows/Linux) để mở Extensions panel
3. Tìm icon **...** (3 chấm) ở góc trên bên phải của Extensions panel
4. Click vào và tìm **Install from VSIX...** (có thể không có trong một số phiên bản Cursor)
5. Nếu không thấy, dùng **Cách A** ở trên

## Cách 2: Cài từ Command Palette (Cách đơn giản nhất) ⭐

Đây là cách **khuyến nghị nhất** vì luôn hoạt động trong mọi phiên bản Cursor:

1. Build extension như Bước 1 ở trên
2. Mở Cursor
3. Nhấn `Cmd+Shift+P` (Mac) hoặc `Ctrl+Shift+P` (Windows/Linux)
4. Gõ: `Install from VSIX` (không cần gõ đầy đủ, Cursor sẽ tự động gợi ý)
5. Chọn command **Extensions: Install from VSIX...**
6. Chọn file `.vsix` từ file picker
7. Reload Cursor (`Cmd+R` / `Ctrl+R`)
8. Vào **Settings** > **Color Theme** > Chọn theme bạn muốn

## Cách 3: Cài từ GitHub Release (Nếu đã publish)

1. Vào GitHub repository
2. Download file `.vsix` từ phần Releases
3. Làm theo Cách 1 hoặc Cách 2

## Cách 4: Publish lên VS Code Marketplace (Tự động cài được trên Cursor)

Nếu extension đã được publish lên VS Code Marketplace, bạn có thể:

1. Mở Cursor
2. Vào Extensions
3. Tìm kiếm "Evondev Dracula"
4. Click Install

**Lưu ý**: Cursor có thể truy cập VS Code Marketplace, nhưng không phải tất cả extensions đều hiển thị. Nếu không tìm thấy, dùng Cách 1.

## Troubleshooting

### Lỗi: "Extension not compatible"

- Đảm bảo đã build extension với version mới nhất của `vsce`
- Kiểm tra `engines.vscode` trong `package.json` phải tương thích

### Lỗi: "Cannot find module"

- Chạy `npm install` trước khi build
- Đảm bảo đã cài `@vscode/vsce` globally hoặc locally

### Extension không hiển thị theme

- Reload Cursor sau khi cài
- Kiểm tra trong Settings > Color Theme xem theme có xuất hiện không
- Đảm bảo file theme JSON trong thư mục `themes/` đều hợp lệ

## Build và Push lên GitHub

```bash
# 1. Build extension
npm run package

# 2. Commit và push
git add .
git commit -m "Update extension version"
git push

# 3. Tạo GitHub Release (tùy chọn)
# - Vào GitHub > Releases > Create new release
# - Upload file .vsix vào release
```

## Publish lên VS Code Marketplace

```bash
# Login vào marketplace (chỉ cần làm 1 lần)
vsce login evondev

# Publish extension
npm run publish
# hoặc
vsce publish
```

Sau khi publish, extension sẽ tự động có sẵn trên Cursor thông qua VS Code Marketplace.

