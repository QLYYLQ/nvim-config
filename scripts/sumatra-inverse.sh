#!/bin/bash
# SumatraPDF 反向搜索脚本
# 用法: sumatra-inverse.sh <line> <file>

LINE="$1"
WIN_FILE="$2"

# 转换 Windows 路径到 WSL 路径
WSL_FILE=$(wslpath -u "$WIN_FILE" 2>/dev/null)
[ -z "$WSL_FILE" ] && exit 1

# 读取 servername
SERVER=$(cat /tmp/nvim-latex-server.txt 2>/dev/null)

# 检查 server socket 是否存在
if [ -n "$SERVER" ] && [ -S "$SERVER" ]; then
    # 发送命令到已有的 nvim 实例
    nvim --server "$SERVER" --remote-send "<Cmd>edit $WSL_FILE<CR><Cmd>$LINE<CR>zz"
fi
