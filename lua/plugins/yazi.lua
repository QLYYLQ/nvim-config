-- ~/.config/nvim/lua/plugins/yazi.lua
return {
  "mikavilpas/yazi.nvim",
  version = "*", -- 用最新稳定版
  event = "VeryLazy", -- 懒加载
  dependencies = {
    { "nvim-lua/plenary.nvim", lazy = true },
  },

  -- 这里是你在 nvim 里的快捷键，可以按自己习惯改
  keys = {
    -- 在当前文件所在目录打开 yazi（常用）
    {
      "<leader>-",
      mode = { "n", "v" },
      "<cmd>Yazi<cr>",
      desc = "Yazi (at current file)",
    },
    -- 在 nvim 当前工作目录打开 yazi
    {
      "<leader>fw",
      "<cmd>Yazi cwd<cr>",
      desc = "Yazi (cwd)",
    },
    -- 重新打开上一次的 yazi 会话
    {
      "<C-up>",
      "<cmd>Yazi toggle<cr>",
      desc = "Yazi (toggle last session)",
    },
  },

  ---@type YaziConfig
  opts = {
    -- 如果你希望 `:e 目录` 时自动用 yazi 打开，可以设成 true
    -- 先用 false 试一阵，适应了再改
    open_for_directories = false,

    -- yazi.nvim 自己的按键（在浮窗里按 F1 看说明）
    keymaps = {
      show_help = "<F1>",
      -- 其他高级操作先不用管，默认就够用了
    },
  },

  -- 如果以后 open_for_directories = true，官方建议顺手禁掉 netrw
  init = function()
    -- 这一句只是防止 netrw 抢占目录打开行为
    -- 如果你从来不用 netrw，保留它就行
    -- vim.g.loaded_netrwPlugin = 1
  end,
}
