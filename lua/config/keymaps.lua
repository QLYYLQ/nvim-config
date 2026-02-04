-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Focus explorer (open if closed, focus if open)
vim.keymap.set("n", "<C-e>", function()
  local pickers = Snacks.picker.get({ source = "explorer" })
  if #pickers > 0 then
    pickers[1]:focus()
  else
    Snacks.explorer.open()
  end
end, { desc = "Focus Explorer" })

-- Exit terminal mode with <C-Space>
vim.keymap.set("t", "<C-Space>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Focus terminal (open if closed, focus if open)
vim.keymap.set("n", "<A-t>", function()
  local terms = Snacks.terminal.list()
  if #terms > 0 then
    terms[1]:focus()
  else
    Snacks.terminal.toggle()
  end
end, { desc = "Focus Terminal" })
