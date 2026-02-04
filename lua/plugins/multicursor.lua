return {
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0", -- 建议跟 README 一样锁到 1.0 分支
    event = "VeryLazy", -- LazyVim 推荐的懒加载方式
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup() -- 一定要先 setup，后面那些函数才是有效的

      local set = vim.keymap.set

      -- ========= 基础：上下加光标 =========
      -- 普通/可视模式，直接在当前光标的上下各加一个光标
      set({ "n", "x" }, "<A-k>", function()
        mc.lineAddCursor(-1)
      end)
      set({ "n", "x" }, "<A-j>", function()
        mc.lineAddCursor(1)
      end)

      -- 跳过一行再加光标
      set({ "n", "x" }, "<leader><A-k>", function()
        mc.lineSkipCursor(-1)
      end)
      set({ "n", "x" }, "<leader><A-j>", function()
        mc.lineSkipCursor(1)
      end)

      -- ========= 匹配单词/选区来加光标 =========
      -- <leader>mn：按一次加一个下一个匹配
      set({ "n", "x" }, "<leader>mn", function()
        mc.matchAddCursor(1)
      end)
      -- <leader>mN：往前找一个匹配
      set({ "n", "x" }, "<leader>mN", function()
        mc.matchAddCursor(-1)
      end)
      -- <leader>ms / <leader>mS：遇到不想加的可以跳过
      set({ "n", "x" }, "<leader>ms", function()
        mc.matchSkipCursor(1)
      end)
      set({ "n", "x" }, "<leader>mS", function()
        mc.matchSkipCursor(-1)
      end)

      -- <leader>ma：一次性对当前单词/选区的所有匹配加光标（“matchAllAddCursors”）
      set({ "n", "x" }, "<leader>ma", mc.matchAllAddCursors)

      -- ========= 鼠标支持（可选） =========
      set("n", "<C-LeftMouse>", mc.handleMouse)
      set("n", "<C-LeftDrag>", mc.handleMouseDrag)
      set("n", "<C-LeftRelease>", mc.handleMouseRelease)

      -- ========= 启用/禁用/清理光标 =========
      set({ "n", "x" }, "<C-q>", mc.toggleCursor)

      -- ========= 多光标专用按键层 =========
      mc.addKeymapLayer(function(layer_set)
        -- 在多个光标之间轮换“主光标”
        layer_set({ "n", "x" }, "<left>", mc.prevCursor)
        layer_set({ "n", "x" }, "<right>", mc.nextCursor)

        -- 删除当前主光标
        layer_set({ "n", "x" }, "<leader>mx", mc.deleteCursor)

        -- Esc：有光标 -> 清除；没光标 -> 重新启用
        layer_set("n", "<Esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)

      -- ========= 视觉效果（高亮）可选 =========
      local hl = vim.api.nvim_set_hl
      hl(0, "MultiCursorCursor", { reverse = true })
      hl(0, "MultiCursorVisual", { link = "Visual" })
      hl(0, "MultiCursorSign", { link = "SignColumn" })
      hl(0, "MultiCursorMatchPreview", { link = "Search" })
      hl(0, "MultiCursorDisabledCursor", { reverse = true })
      hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
      hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
    end,
  },
}
