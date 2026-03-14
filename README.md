# Zig 交叉编译

## 简介

展示 Zig 强大的交叉编译能力。

## 启动

```bash
zig run cross.zig
```

## 教程

### 交叉编译

Zig 支持直接交叉编译到任何目标平台：

```bash
# Linux
zig build-exe main.zig -target x86_64-linux-gnu

# Windows
zig build-exe main.zig -target x86_64-windows-gnu

# ARM Linux
zig build-exe main.zig -target aarch64-linux-gnu

# macOS
zig build-exe main.zig -target aarch64-macos
```

### 优势

- 内置交叉编译，无需安装额外工具链
- 静态链接，生成单个可执行文件
- 不依赖系统 C 库
