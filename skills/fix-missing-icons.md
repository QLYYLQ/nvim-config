# 修复 Neovim 文件图标显示问题

## 问题描述

在 nvim Explorer (`<leader>e`) 中，`uv.lock`、`pyproject.toml`、`.gitignore` 等文件显示空白图标，而终端 eza 命令能正确显示图标。

## 排查过程

### 1. 确认问题来源

首先确认终端字体支持 Nerd Font 图标（eza 能正常显示），问题出在 nvim 的图标插件配置。

### 2. 识别图标插件

LazyVim 使用两个图标相关插件：
- `mini.icons` - 主要图标提供者，优先级更高
- `nvim-web-devicons` - 备用图标提供者

通过命令检查当前图标来源：
```vim
:lua print(require("nvim-web-devicons").get_icon("uv.lock"))
```

发现返回的图标来自 `MiniIconsOrange`，说明 mini.icons 在提供图标。

### 3. 理解图标字体差异

**关键发现**：mini.icons 使用 `nf-md-*`（Material Design）系列图标，而 eza 使用 `nf-dev-*`（devicons）系列。UbuntuMono Nerd Font 可能不完全支持 Material Design 系列。

### 4. 获取正确的 Unicode 编码

使用 xxd 检查 eza 显示的图标实际 Unicode 编码：

```bash
cd /tmp && touch uv.lock pyproject.toml .gitignore
eza --icons=always uv.lock | head -c 4 | xxd -p
# 输出: ef80a320 -> U+F023
eza --icons=always pyproject.toml | head -c 4 | xxd -p
# 输出: ee988620 -> U+E606
eza --icons=always -a .gitignore | head -c 4 | xxd -p
# 输出: f3b08aa2 -> U+F02A2
```

### 5. 配置 mini.icons 覆盖

在 `lua/plugins/mini-icons.lua` 中覆盖特定文件的图标：

```lua
return {
  "nvim-mini/mini.icons",
  opts = {
    file = {
      ["uv.lock"] = { glyph = "\u{f023}", hl = "MiniIconsYellow" },
      ["pyproject.toml"] = { glyph = "\u{e606}", hl = "MiniIconsYellow" },
      [".gitignore"] = { glyph = "\u{f02a2}", hl = "MiniIconsRed" },
    },
  },
}
```

## 尝试过的失败方案

1. **配置 nvim-web-devicons 的 `override_by_filename`**：mini.icons 优先级更高，配置被忽略

2. **禁用 mini.icons 只用 nvim-web-devicons**：导致文件夹图标（如 `.git`）丢失，因为 snacks explorer 依赖 mini.icons 提供目录图标

3. **直接粘贴图标字符**：字符在不同编辑器/终端间可能变形，使用 `\u{xxxx}` Unicode 转义更可靠

## 关键知识点

1. **图标优先级**：snacks.nvim 的 `util.icon()` 函数先尝试 MiniIcons，失败后才用 nvim-web-devicons

2. **Nerd Font 系列**：
   - `nf-md-*` (Material Design) - mini.icons 默认使用
   - `nf-dev-*` (devicons) - eza 和 nvim-web-devicons 使用
   - 不同字体对这两个系列的支持程度不同

3. **UTF-8 编码解析**：
   - 3 字节序列：`ee xx xx` 或 `ef xx xx` -> U+Exxx 或 U+Fxxx
   - 4 字节序列：`f3 xx xx xx` -> U+Fxxxx（Private Use Area）

4. **保留 mini.icons 的必要性**：snacks explorer 的目录图标依赖 mini.icons，完全禁用会导致功能缺失
