local vault_path = "/mnt/f/Study-Notes"

-- Preview function that converts wikilink images for notes in the vault
local function obsidian_preview()
  local buf_path = vim.api.nvim_buf_get_name(0)

  -- Not in vault: use default preview
  if not vim.startswith(buf_path, vault_path) then
    vim.cmd("MarkdownPreviewToggle")
    return
  end

  local buf_dir = vim.fn.fnamemodify(buf_path, ":h")

  -- Search upward from buf_dir for 图片/filename
  local function find_image(filename)
    if filename == "" or filename:match("%.%.") then
      return nil
    end
    local dir = buf_dir
    while #dir >= #vault_path do
      local candidate = dir .. "/图片/" .. filename
      if vim.fn.filereadable(candidate) == 1 then
        local result = vim.fn.systemlist({ "realpath", "--relative-to=" .. buf_dir, candidate })
        if vim.v.shell_error == 0 and result[1] and #result[1] > 0 then
          return result[1]
        end
      end
      local parent = vim.fn.fnamemodify(dir, ":h")
      if parent == dir then
        break
      end
      dir = parent
    end
    return nil
  end

  -- Convert wikilink images to standard markdown
  local function convert_wikilinks(lines)
    local result = {}
    for _, line in ipairs(lines) do
      local new_line = line:gsub("!%[%[([^|%]]-)|?[^%]]*%]%]", function(name)
        local rel_path = find_image(name)
        if rel_path then
          local encoded = rel_path:gsub(" ", "%%20")
          return "![" .. name .. "](" .. encoded .. ")"
        end
        return "![[" .. name .. "]]"
      end)
      table.insert(result, new_line)
    end
    return result
  end

  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local converted = convert_wikilinks(lines)

  -- Write temp file in same directory (so relative paths work)
  local tmp_name = buf_dir .. "/.obsidian-preview-" .. vim.fn.getpid() .. ".md"
  vim.fn.writefile(converted, tmp_name)

  local source_buf = vim.api.nvim_get_current_buf()
  local augroup = vim.api.nvim_create_augroup("ObsidianPreviewSync", { clear = true })

  local function cleanup()
    vim.fn.delete(tmp_name)
    pcall(vim.api.nvim_del_augroup_by_id, augroup)
  end

  -- Open temp file and start preview
  vim.cmd("edit " .. vim.fn.fnameescape(tmp_name))
  local tmp_buf = vim.api.nvim_get_current_buf()
  vim.cmd("MarkdownPreview")

  -- Sync changes from source buffer to temp file
  vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
    group = augroup,
    buffer = source_buf,
    callback = function()
      local src_lines = vim.api.nvim_buf_get_lines(source_buf, 0, -1, false)
      vim.fn.writefile(convert_wikilinks(src_lines), tmp_name)
      if vim.api.nvim_buf_is_valid(tmp_buf) then
        vim.api.nvim_buf_call(tmp_buf, function()
          vim.cmd("checktime")
        end)
      end
    end,
  })

  -- Clean up when temp buffer is deleted or preview stops
  vim.api.nvim_create_autocmd("BufDelete", {
    group = augroup,
    buffer = tmp_buf,
    once = true,
    callback = cleanup,
  })
  vim.api.nvim_create_autocmd("User", {
    pattern = "MarkdownPreviewStop",
    group = augroup,
    once = true,
    callback = function()
      if vim.api.nvim_buf_is_valid(tmp_buf) then
        vim.api.nvim_buf_delete(tmp_buf, { force = true })
      end
      cleanup()
    end,
  })

  -- Go back to original buffer
  vim.api.nvim_set_current_buf(source_buf)
end

return {
  -- Obsidian vault editing support
  {
    "obsidian-nvim/obsidian.nvim",
    version = false,
    lazy = true,
    ft = "markdown",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      workspaces = {
        { name = "Study-Notes", path = vault_path },
      },
      attachments = {
        folder = "图片",
      },
      preferred_link_style = "wiki",
      legacy_commands = false,
      ui = { enable = false },
      completion = { blink = true },
      picker = { name = "snacks.pick" },
      note_id_func = function(title)
        return title
      end,
    },
    keys = {
      { "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Quick Switch (Obsidian)" },
      { "<leader>os", "<cmd>Obsidian search<cr>", desc = "Search (Obsidian)" },
      { "<leader>on", "<cmd>Obsidian new<cr>", desc = "New Note (Obsidian)" },
      { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Backlinks (Obsidian)" },
      { "<leader>ot", "<cmd>Obsidian tags<cr>", desc = "Tags (Obsidian)" },
      { "<leader>od", "<cmd>Obsidian today<cr>", desc = "Today's Note (Obsidian)" },
      { "<leader>op", "<cmd>Obsidian paste_img<cr>", desc = "Paste Image (Obsidian)" },
    },
    -- Override <leader>cp with wikilink-aware preview after all other mappings
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function(ev)
          vim.schedule(function()
            if vim.api.nvim_buf_is_valid(ev.buf) then
              vim.keymap.set("n", "<leader>cp", obsidian_preview, { buffer = ev.buf, desc = "Markdown Preview" })
            end
          end)
        end,
      })
    end,
  },
}
