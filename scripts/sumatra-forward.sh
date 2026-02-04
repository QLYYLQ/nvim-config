#!/bin/bash
# vimtex 正向搜索 wrapper：转换 WSL 路径为 Windows 路径
# 用法: sumatra-forward.sh <tex_file> <line_number> <pdf_file>

TEX_FILE="$1"
LINE="$2"
PDF_FILE="$3"

# 转换为 Windows 路径
WIN_TEX=$(wslpath -w "$TEX_FILE")
WIN_PDF=$(wslpath -w "$PDF_FILE")

# 调用 SumatraPDF（先打开 PDF，再执行 forward-search）
"/mnt/f/files/SumatraPDF/SumatraPDF.exe" "$WIN_PDF" -reuse-instance -forward-search "$WIN_TEX" "$LINE"
