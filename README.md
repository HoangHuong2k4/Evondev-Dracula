# Dracula High Contrast Theme for Visual Studio Code & Cursor 🧛🏻‍♂️

> This Theme based on [dracula-official](https://github.com/dracula/dracula-theme) 🙏

![Preview](https://raw.githubusercontent.com/evondev/evondev-dracula/master/preview.png)

## Installation

### For Visual Studio Code

1. Open Extensions sidebar panel in VS Code. **View → Extensions**
2. Search for **Evondev Dracula**
3. Click **Install** to install it.
4. Click **Reload** to reload the editor.
5. File > Preferences > Color Theme > Dracula High Contrast

### For Cursor

#### Cách 1: Cài từ VSIX file (Khuyến nghị)

1. Build extension thành file `.vsix`:
```bash
# Cài dependencies
npm install

# Build extension
npm run package
```

Hoặc dùng script tự động:
```bash
# Mac/Linux
./build.sh

# Windows  
build.bat
```

2. Mở Cursor
3. Nhấn `Cmd+Shift+P` (Mac) hoặc `Ctrl+Shift+P` (Windows/Linux) để mở Command Palette
4. Gõ: `Install from VSIX` và chọn **Extensions: Install from VSIX...**
5. Chọn file `.vsix` vừa build
6. Reload Cursor
7. Vào **Settings** > **Color Theme** > Chọn theme bạn muốn

#### Cách 2: Cài từ local folder

1. Clone hoặc download repository này
2. Mở terminal trong folder project
3. Build extension:
```bash
npm install
npm run package
```

4. Mở Cursor, vào **Extensions**
5. Click vào menu **...** > **Install from VSIX...** hoặc dùng command:
   - Mở Command Palette (Cmd+Shift+P / Ctrl+Shift+P)
   - Gõ: `Extensions: Install from VSIX...`
   - Chọn file `.vsix` đã build

#### Cách 3: Cài trực tiếp từ folder (Development mode)

1. Clone repository này
2. Mở Cursor
3. Vào **Extensions** > Click **...** > **Install from VSIX...**
4. Hoặc build và cài:
```bash
npm install -g @vscode/vsce
npm run package
# Sau đó cài file .vsix như hướng dẫn trên
```

📖 **Xem hướng dẫn chi tiết**: [INSTALL_CURSOR.md](./INSTALL_CURSOR.md)

## Scheme color

- Evondev Dracula High Contrast New Color ✨
- Evondev Dracula Night Contrast New color ✨
- Evondev Dracula High Contrast ⭐️
- Evondev Dracula Night Contrast 🦉
- Evondev Dracula New Contrast ❤️
- Evondev Dracula Normal Contrast 🤩
- Evondev Dracula Author 🎨
- Evondev Dracula Darker Contrast 🌙
- Evondev Dracula Darker Contrast New Color 🌙✨

## My settings.json

[Settings Json](https://github.com/evondev/evondev-dracula/blob/master/evondev-settings.json)

## My other extensions

- [Evondev Snippets](https://marketplace.visualstudio.com/items?itemName=evondev.evondev-snippets)
- [Evondev - HTML to CSS Class](https://marketplace.visualstudio.com/items?itemName=evondev.generate-css-class)
- [Evondev - Indent Rainbow Palettes](https://marketplace.visualstudio.com/items?itemName=evondev.indent-rainbow-palettes)

## Font

[SF Mono Ligatures](https://github.com/kube/sf-mono-ligaturized).

## Development

### Build extension

**Cách 1: Dùng npm script (Khuyến nghị)**
```bash
# Cài dependencies
npm install

# Build thành file .vsix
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

### Publish extension

```bash
# Publish lên VS Code Marketplace
npm run publish
```

### Push lên GitHub

**Cách 1: Dùng script tự động (Khuyến nghị)**
```bash
./setup-github.sh
```

**Cách 2: Làm thủ công**
```bash
# 1. Khởi tạo git (nếu chưa có)
git init

# 2. Add files
git add .

# 3. Commit
git commit -m "Initial commit: Evondev Dracula theme with Cursor support"

# 4. Kết nối với GitHub (thay URL bằng repo của bạn)
git remote add origin https://github.com/<username>/<repo-name>.git

# 5. Push lên GitHub
git branch -M main
git push -u origin main
```

📖 **Xem hướng dẫn chi tiết**: 
- [INSTALL_CURSOR.md](./INSTALL_CURSOR.md) - Cài extension cho Cursor
- [GITHUB_SETUP.md](./GITHUB_SETUP.md) - Kết nối và push lên GitHub
