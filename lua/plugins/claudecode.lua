-- ~/.config/nvim/lua/plugins/claudecode.lua
-- Claude Code integration via agentic.nvim (ACP-based native UI)
-- Replaces coder/claudecode.nvim with carlos-algms/agentic.nvim

return {
  -- Disable old plugin explicitly
  { "coder/claudecode.nvim", enabled = false },

  -- agentic.nvim: Claude Code with native chat sidebar + diff preview
  {
    "carlos-algms/agentic.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    keys = {
      -- AI/Claude group
      { "<leader>a", group = "AI/Claude", icon = "" },

      -- === Panel Controls ===
      {
        "<leader>ac",
        function()
          require("agentic").toggle()
        end,
        mode = { "n", "i", "t", "v" },
        desc = "Toggle Claude",
      },
      {
        "<leader>af",
        function()
          require("agentic").open()
        end,
        desc = "Focus/Open Claude",
      },
      {
        "<leader>aq",
        function()
          require("agentic").close()
        end,
        desc = "Close Claude",
      },

      -- === Layout ===
      {
        "<leader>al",
        function()
          require("agentic").rotate_layout({ "right", "bottom" })
        end,
        mode = { "n", "i", "t", "v" },
        desc = "Rotate layout (right/bottom)",
      },

      -- === Context Management ===
      {
        "<leader>ab",
        function()
          require("agentic").add_file()
        end,
        desc = "Add buffer to Claude",
      },
      {
        "<leader>ab",
        function()
          require("agentic").add_selection()
        end,
        mode = "v",
        desc = "Add selection to Claude",
      },
      {
        "<leader>ap",
        function()
          local agentic = require("agentic")
          local mode = vim.fn.mode()
          if mode == "v" or mode == "V" then
            agentic.add_selection()
          else
            agentic.add_file()
          end
          agentic.open()
        end,
        mode = { "n", "i", "v" },
        desc = "Post to Claude and focus",
      },

      -- === Session Management ===
      {
        "<leader>aor",
        function()
          require("agentic").restore_session()
        end,
        mode = { "n", "i", "t", "v" },
        desc = "Restore session",
      },
      {
        "<leader>aN",
        function()
          require("agentic").new_session()
        end,
        desc = "New Claude session",
      },

      -- === Generation Control ===
      {
        "<leader>aS",
        function()
          require("agentic").stop_generation()
        end,
        desc = "Stop generation",
      },
    },

    opts = {
      windows = {
        position = "right",
        width = "30%",
      },
    },
  },
}
