# macOS 签名绕过工具 🔓

一个简单易用的原生 macOS 应用，用于移除应用的 Quarantine 属性，解决"已损坏，无法打开"或"无法验证开发者"的问题。

![macOS](https://img.shields.io/badge/macOS-10.6+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Language](https://img.shields.io/badge/language-AppleScript-orange.svg)

## ✨ 特性

- 🎯 **原生应用** - 纯 AppleScript 编写，完全原生 macOS 体验
- ⚡️ **零依赖** - 无需安装 Python 或任何其他依赖
- 🖱️ **双模式操作** - 支持拖放和文件选择两种方式
- 🔒 **安全可靠** - 使用系统原生权限管理，需要管理员密码
- 🌐 **Universal Binary** - 同时支持 Intel 和 Apple Silicon Mac
- 🔄 **批量处理** - 支持连续处理多个应用
- 💻 **原生界面** - 使用 macOS 原生对话框，界面友好

## 📸 预览

应用图标：

<img src="appico.png" width="128" alt="应用图标">

## 🚀 安装

### 方式 1：下载 Release（推荐）

1. 前往 [Releases](../../releases) 页面
2. 下载最新版本的 `签名绕过工具.app.zip`
3. 解压后得到 `签名绕过工具.app`
4. 首次运行：右键点击应用 → 选择「打开」→ 再次点击「打开」

### 方式 2：从源码构建

```bash
# 克隆仓库
git clone https://github.com/你的用户名/macos-signature-bypass.git
cd macos-signature-bypass

# 编译应用
osacompile -o "签名绕过工具.app" "signature_bypass_final.scpt"

# 添加图标（可选）
# 图标会自动包含在应用中
```

## 📖 使用方法

### 方法 1：拖放使用（推荐）

1. 找到需要处理的 `.app` 应用
2. 直接拖放到 `签名绕过工具.app` 图标上
3. 在弹出的确认对话框中点击「确定」
4. 输入管理员密码
5. 完成！

### 方法 2：双击选择

1. 双击运行 `签名绕过工具.app`
2. 在欢迎界面点击「选择应用」
3. 在文件选择器中找到并选择需要处理的应用
4. 点击「确定」确认操作
5. 输入管理员密码
6. 完成！

### 批量处理

处理完一个应用后，点击「继续处理」可以立即处理下一个应用，无需重新启动工具。

## 🔧 技术原理

此工具执行以下命令来移除 Quarantine 属性：

```bash
xattr -r -d com.apple.quarantine /path/to/Application.app
```

### 什么是 Quarantine 属性？

`com.apple.quarantine` 是 macOS 的 Gatekeeper 安全机制为从互联网下载的文件添加的扩展属性。这个属性会导致：

- 首次打开时显示警告对话框
- 某些情况下显示"已损坏，无法打开"错误
- 阻止应用正常运行

移除此属性后，macOS 会将应用视为本地应用，不再进行额外的安全检查。

## 🛡️ 安全说明

⚠️ **重要提示**：

- 仅处理来自**可信来源**的应用
- 此工具不会修改应用本身，只移除系统标记
- 建议在处理前使用杀毒软件扫描
- 移除 Quarantine 属性会绕过 macOS 的安全检查，请自行承担风险

此工具适用于以下场景：

✅ 从可信开发者处获得的未签名应用
✅ 自己编译的应用
✅ 开源项目构建的应用
✅ 旧版本应用无法通过现代 macOS 验证

❌ 不建议用于来源不明的应用
❌ 不能解决应用本身的兼容性问题

## 💡 常见问题

### Q: 首次运行提示"无法打开"怎么办？

**A:** 这是因为工具本身也有 Quarantine 属性。解决方法：

1. 右键点击应用 → 选择「打开」→ 在对话框中再次点击「打开」
2. 或在终端运行：
   ```bash
   xattr -cr "签名绕过工具.app"
   ```

### Q: 处理后应用仍然无法打开？

**A:** 可能的原因：

- 应用本身已损坏（非签名问题）
- 应用与当前系统版本不兼容
- 应用缺少必要的依赖或框架
- 应用需要 Rosetta 2（Apple Silicon Mac）

### Q: 为什么需要管理员密码？

**A:** `xattr` 命令修改应用的扩展属性需要管理员权限，这是 macOS 的安全机制。

### Q: 这个工具安全吗？

**A:**

- ✅ 工具本身是开源的，代码可以审查
- ✅ 使用系统原生 API，不含恶意代码
- ✅ 仅执行单一操作（移除 Quarantine 属性）
- ⚠️ 但请确保处理的应用来自可信来源

### Q: 支持哪些 macOS 版本？

**A:** macOS 10.6 (Snow Leopard) 及更高版本。在 macOS 15.7+ 上测试通过。

## 🛠️ 技术细节

### 开发技术栈

- **语言**: AppleScript
- **编译器**: osacompile (系统自带)
- **图标工具**: sips, iconutil
- **架构**: Universal Binary (x86_64 + arm64)

### 项目结构

```
.
├── README.md                      # 项目说明文档
├── signature_bypass_final.scpt    # AppleScript 源代码
├── appico.png                     # 应用图标源文件
└── 签名绕过工具.app                # 编译后的应用
    ├── Contents
    │   ├── Info.plist             # 应用配置
    │   ├── MacOS
    │   │   └── droplet            # 可执行文件 (Universal Binary)
    │   └── Resources
    │       ├── droplet.icns       # 应用图标
    │       ├── droplet.rsrc       # 资源文件
    │       └── Scripts
    │           └── main.scpt      # 主脚本
```

### 核心代码片段

```applescript
-- 执行移除 Quarantine 属性
do shell script "xattr -r -d com.apple.quarantine " & quoted form of appPath with administrator privileges
```

## 📋 系统要求

- macOS 10.6 或更高版本
- 管理员权限（执行时需要输入密码）

## 📜 许可证

MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## 🤝 贡献

欢迎贡献代码、报告问题或提出建议！

### 如何贡献

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

### 报告问题

如果遇到问题，请在 [Issues](../../issues) 页面提交，包含以下信息：

- macOS 版本
- 芯片类型 (Intel / Apple Silicon)
- 详细的错误描述
- 复现步骤

## 📝 更新日志

### v1.0.0 (2026-01-07)

- 🎉 首次发布
- ✨ 支持拖放和选择两种操作方式
- ✨ 原生 macOS 界面
- ✨ 批量处理支持
- ✨ Universal Binary 支持
- ✨ 自定义应用图标

## 🙏 致谢

感谢所有使用和支持本项目的用户！

## ⚠️ 免责声明

本工具仅供学习和合法用途使用。使用本工具绕过系统安全检查需自行承担风险。作者不对因使用本工具导致的任何损失负责。请确保只处理来自可信来源的应用。

---

<p align="center">
  如果这个项目对你有帮助，请给个 ⭐️ Star 支持一下！
</p>

<p align="center">
  Made with ❤️ for macOS users
</p>
