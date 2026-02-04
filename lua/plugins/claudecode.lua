-- ~/.config/nvim/lua/plugins/claudecode.lua
-- Claude Code 与 Neovim 集成 (multisession provider)
-- 每个 tab 拥有独立的 Claude 会话，支持 side/float 布局切换

local CCProvider = require("lib.claudecode-provider").init({
  layout = {
    default = "side",
    side = {
      position = "right",
      width = 0.25,
    },
    float = {
      width = 0.6,
      height = 0.8,
      backdrop = false,
      border = "rounded",
    },
    common = {
      wo = {
        winbar = "",
      },
      keys = {
        claude_hide = {
          "<leader>aq",
          function(self)
            self:hide()
          end,
          mode = "t",
          desc = "Hide Claude",
        },
      },
    },
  },
})

return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  event = "VeryLazy",

  keys = {
    -- 定义 <leader>a 组，显示在 which-key 中
    { "<leader>a", group = "AI/Claude", icon = "" },

    -- 打开/关闭当前 tab 的 Claude Code 终端（侧边栏）
    {
      "<leader>ac",
      function()
        CCProvider.open_on_side()
      end,
      desc = "Toggle Claude (side)",
    },

    -- 打开/关闭 Claude 浮动窗口
    {
      "<leader>ag",
      function()
        CCProvider.open_float()
      end,
      desc = "Toggle Claude (float)",
    },

    -- 继续上次会话（--continue）
    {
      "<leader>asc",
      function()
        CCProvider.open_on_side("continue")
      end,
      desc = "Continue last session (side)",
    },

    -- 恢复会话（--resume，可选择历史会话）
    {
      "<leader>asr",
      function()
        CCProvider.open_on_side("resume")
      end,
      desc = "Resume session (side)",
    },

    -- 关闭当前 tab 的 Claude 终端（彻底关闭进程）
    {
      "<leader>aq",
      function()
        CCProvider.close_for_reopen()
      end,
      desc = "Quit Claude session",
    },

    -- 切换布局：side <-> float
    {
      "<leader>al",
      function()
        CCProvider.toggle_layout()
      end,
      desc = "Toggle layout (side/float)",
    },

    -- 聚焦到当前 tab 的 Claude 会话窗口
    {
      "<leader>af",
      function()
        CCProvider.focus()
      end,
      desc = "Focus Claude Code",
    },

    -- 将当前 buffer 添加到 Claude 上下文
    {
      "<leader>ab",
      function()
        vim.cmd("ClaudeCodeAdd " .. vim.fn.expand("%:p"))
      end,
      desc = "Add buffer to Claude",
    },

    -- 将选中的代码发送给 Claude（可视模式）
    {
      "<leader>ab",
      function()
        vim.cmd("ClaudeCodeSend")
      end,
      mode = "v",
      desc = "Add selection to Claude",
    },

    -- 调整 Claude 窗口宽度
    { "<leader>a[", "<cmd>vertical resize -10<cr>", desc = "Decrease width" },
    { "<leader>a]", "<cmd>vertical resize +10<cr>", desc = "Increase width" },
    {
      "<leader>aw",
      function()
        -- 在 25%, 35%, 45%, 55% 之间循环
        local width = vim.api.nvim_win_get_width(0)
        local total = vim.o.columns
        local ratio = width / total
        local new_ratio
        if ratio < 0.30 then
          new_ratio = 0.35
        elseif ratio < 0.40 then
          new_ratio = 0.45
        elseif ratio < 0.50 then
          new_ratio = 0.55
        else
          new_ratio = 0.25
        end
        vim.cmd("vertical resize " .. math.floor(total * new_ratio))
      end,
      desc = "Cycle window width",
    },
  },

  ---@type ClaudeCodeOptions
  opts = {
    terminal = {
      provider = CCProvider,
    },
    diff_opts = {
      open_in_new_tab = true,
      keep_terminal_focus = true,
    },
  },
}
