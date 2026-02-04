-- ~/.config/nvim/lua/plugins/lsp_manual.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.setup = opts.setup or {}

      --------------------------------------------------------------------------
      -- ✅ Python: 默认生效（pyright 自动 attach）
      --------------------------------------------------------------------------
      opts.servers.pyright = opts.servers.pyright or {}

      -- 你 Mason 里也装了 ruff（ruff LSP）。如果你想用它，也保持默认启用即可：
      -- opts.servers.ruff = opts.servers.ruff or {}

      --------------------------------------------------------------------------
      -- ✅ Prose / Markdown: 手动 enable 才生效
      --------------------------------------------------------------------------
      -- 建议只用 ltex_plus（避免 ltex 与 ltex_plus 重复报错）
      opts.servers.ltex = { enabled = false }

      local manual_servers = {
        -- 语法/拼写/语法检查（LTeX+）
        ltex_plus = {
          filetypes = { "markdown", "text" },
          -- root_markers：决定“workspace 根目录”怎么找
          -- 你可以在笔记目录放一个空文件 .ltex 作为根标记（最省事）
          root_markers = { ".git", ".ltex" },
          settings = {
            ltex = {
              language = "en-US",
              checkFrequency = "save",
            },
          },
        },

        -- Markdown LSP（marksman）
        marksman = {
          filetypes = { "markdown" },
          root_markers = { ".git", ".ltex" },
        },
      }

      for name, conf in pairs(manual_servers) do
        opts.servers[name] = vim.tbl_deep_extend("force", opts.servers[name] or {}, conf)

        -- 关键：只配置，不自动 enable（manual only）
        opts.setup[name] = function(server, server_opts)
          vim.lsp.config(server, server_opts)
          return true
        end
      end
    end,
  },
}
