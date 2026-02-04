return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- 关键：不要在安装/更新插件时自动 TSUpdate
    build = function() end,
    opts = function(_, opts)
      -- 关键：不要自动装/更 parser
      opts.auto_install = false
      opts.sync_install = false

      -- 关键：只固定你需要的语言（至少把 vim/vimdoc 固定住）
      opts.ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "query",
        "python",
        "bash",
        "json",
        "markdown",
        "yaml",
        "toml",
        -- 你常用的再加，比如：
        -- "python", "bash", "json", "markdown", "yaml", "toml"
      }
    end,
  },
}
