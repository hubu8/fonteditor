# FontEditor Desktop

一个基于 Electron 的独立桌面版 FontEditor（字体编辑器）应用程序。

## 快速开始

### 开发模式

```bash
cd electron-app
npm install
npm start
```

### 构建可执行文件

**推荐：使用一键构建脚本**

```bash
# Windows PowerShell（推荐）
cd electron-app
.\build-app.ps1

# 或使用批处理脚本
cd electron-app
.\build-app.bat
```

**手动构建步骤：**

```bash
cd electron-app
npm install
npm run build
```

构建完成后，可执行文件位于 `dist/` 目录下：
- `FontEditor Setup 2.3.1.exe` - 标准版安装程序
- `FontEditor 2.3.1.exe` - 便携版（无需安装，直接运行）

## 更新 FontEditor

当原项目有更新时，直接运行一键构建脚本即可：

```bash
cd electron-app
.\build-app.ps1  # 或 .\build-app.bat
```

手动更新步骤：
1. 回到项目根目录
2. 重新构建：`npm run prod:node-old-version`
3. 将构建结果复制到 electron-app：`Copy-Item -Path dist -Destination electron-app\fonteditor -Recurse -Force`
4. 复制依赖文件：`Copy-Item -Path dep -Destination electron-app\fonteditor\dep -Recurse -Force`
5. 复制字体文件：`Copy-Item -Path font -Destination electron-app\fonteditor\font -Recurse -Force`
6. 重新打包：`cd electron-app; npm run build`

## 项目结构

```
fonteditor/
├─ electron-app/           # 独立的 Electron 应用目录
│  ├─ main.js              # Electron 主进程
│  ├─ package.json         # Electron 应用配置
│  ├─ fonteditor/          # FontEditor 网页应用（从根目录 dist 复制）
│  └─ dist/                # 构建输出目录
└─ ...(原项目文件)
```
