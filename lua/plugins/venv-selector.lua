-- lua/plugins/venv-selector.lua
-- 动态选择 Python 虚拟环境（支持 conda, uv, venv）
return {
  "linux-cultist/venv-selector.nvim",
  -- branch = "regexp" 已不需要，插件已合并回 main
  dependencies = {
    "neovim/nvim-lspconfig",
    "nvim-telescope/telescope.nvim", -- LazyVim 已包含
    "mfussenegger/nvim-dap-python", -- 可选，调试用
  },
  ft = "python", -- 仅在打开 Python 文件时加载
  opts = {
    settings = {
      search = {
        -- 项目内 .venv（uv, poetry, venv 创建的）
        project_venvs = {
          command = "fd -H -I -a -td --max-depth 3 '^\\.venv$|^venv$' .",
        },
        -- Conda 环境
        conda = {
          command = "fd -H -I -a -td . ~/.conda/envs ~/miniconda3/envs ~/anaconda3/envs 2>/dev/null",
        },
        -- uv 全局缓存的虚拟环境
        uv = {
          command = "fd -H -I -a -td . ~/.cache/uv/environments 2>/dev/null",
        },
      },
      options = {
        -- 切换环境后自动通知 pyright
        notify_user_on_venv_activation = true,
      },
    },
  },
  keys = {
    { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "Select Python venv" },
    { "<leader>cV", "<cmd>VenvSelectCached<cr>", desc = "Use cached venv" },
  },
}
