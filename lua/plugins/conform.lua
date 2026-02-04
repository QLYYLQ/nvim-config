-- 代码格式化配置
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "tex-fmt", -- LaTeX 格式化 (Rust, 极快)
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        tex = { "tex-fmt" },
        bib = { "bibtex-tidy" },
      },
      formatters = {
        ["bibtex-tidy"] = {
          prepend_args = {
            "--curly", -- 使用花括号而非引号
            "--sort-fields", -- 排序字段
            "--remove-empty-fields", -- 移除空字段
            "--duplicates=citation", -- 按作者+标题检测重复
            "--merge=combine", -- 合并重复，保留所有字段
          },
        },
      },
    },
  },
}
