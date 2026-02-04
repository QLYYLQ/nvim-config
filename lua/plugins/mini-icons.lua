-- 覆盖 mini.icons 中显示异常的图标，使用 eza/devicons 系列字符
return {
  "nvim-mini/mini.icons",
  opts = {
    file = {
      -- U+F023 锁图标
      ["uv.lock"] = { glyph = "\u{f023}", hl = "MiniIconsYellow" },
      -- U+E606 Python 图标
      ["pyproject.toml"] = { glyph = "\u{e606}", hl = "MiniIconsYellow" },
      -- U+F02A2 Git 图标
      [".gitignore"] = { glyph = "\u{f02a2}", hl = "MiniIconsRed" },
    },
  },
}
