-- lua/plugins/lsp.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- 在 servers 表中配置具体的 LSP 行为
      servers = {
        -- 1. Python 组：保持默认（即自动启动）
        pyright = {
          settings = {
            python = {
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace",
              },
            },
          },
        },
        ruff = {
          -- Ruff 通常作为 linter/formatter 配合非常好用，建议也保持默认开启
        },

        -- 2. Markdown & 文本组：设置为手动启动
        marksman = {
          autostart = true, -- 禁止自动 attach
          single_file_support = true,
          root_dir = function(fname)
            local util = require("lspconfig.util")
            -- 第一层：标准的 .git 或 .marksman.toml 检测
            local root = util.root_pattern(".git", ".marksman.toml")(fname)
            if root then
              return root
            end
            -- 第二层：如果检测不到 .git，就用当前文件所在的文件夹
            if fname and fname ~= "" then
              return vim.fs.dirname(fname)
            end
            -- 第三层（兜底）：如果连文件名都获取不到，直接用当前 Neovim 的工作目录
            return vim.fn.getcwd()
          end,
        },

        -- 其他你在 Mason 中安装但未在此处列出的 server，会使用 LazyVim 的默认配置（通常是自动启动）
      },
    },
  },
}
