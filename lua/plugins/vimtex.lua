return {
  "lervag/vimtex",
  ft = { "tex", "latex", "bib" },
  init = function()
    -- 禁用 vimtex 内置 viewer，使用自定义 WSL 方案
    vim.g.vimtex_view_enabled = 0

    -- latexmk 编译配置
    vim.g.vimtex_compiler_latexmk = {
      aux_dir = "aux",
      options = {
        "-pdf",
        "-shell-escape",
        "-interaction=nonstopmode",
        "-synctex=1",
      },
    }
    vim.g.vimtex_compiler_latexmk_engines = { ["_"] = "-pdf" }

    -- 编译状态显示
    vim.g.vimtex_quickfix_mode = 0 -- 禁用自动 quickfix，手动控制
    vim.g.vimtex_compiler_progname = "nvim"
  end,

  config = function()
    local sumatra = "/mnt/f/files/SumatraPDF/SumatraPDF.exe"

    -- 工具函数：WSL 路径转 Windows 路径
    local function to_win_path(path)
      return vim.fn.system("wslpath -w " .. vim.fn.shellescape(path)):gsub("\n$", "")
    end

    -- 工具函数：获取 PDF 路径
    local function get_pdf_path()
      local root = vim.fn.fnamemodify(vim.fn.expand("%:p"), ":r")
      -- 尝试从 vimtex 获取主文件
      if vim.b.vimtex and vim.b.vimtex.root and vim.b.vimtex.tex then
        local vimtex_root = vim.b.vimtex.root:gsub("/+$", "") -- 移除末尾斜杠
        root = vimtex_root .. "/" .. vim.fn.fnamemodify(vim.b.vimtex.tex, ":t:r")
      end
      return root .. ".pdf"
    end

    -- 工具函数：获取 synctex 路径
    local function get_synctex_path()
      return get_pdf_path():gsub("%.pdf$", ".synctex.gz")
    end

    -- 打开 PDF（编译成功后自动调用，不抢焦点）
    local function open_pdf()
      local win_pdf = to_win_path(get_pdf_path())
      -- 使用 DDE 命令，focus=0 防止抢焦点
      local dde_cmd = string.format('[Open("%s",0,0,1)]', win_pdf)
      vim.fn.jobstart({ sumatra, "-reuse-instance", "-dde", dde_cmd }, { detach = true })
    end

    -- 正向搜索
    local function forward_search()
      local tex_file = vim.fn.expand("%:p")
      local line = vim.fn.line(".")
      local pdf_file = get_pdf_path()

      local win_tex = to_win_path(tex_file)
      local win_pdf = to_win_path(pdf_file)

      vim.fn.jobstart({
        sumatra,
        win_pdf,
        "-reuse-instance",
        "-forward-search",
        win_tex,
        tostring(line),
      }, { detach = true })
    end

    -- 修复 synctex 路径（/mnt/x/... → X:\...）
    local function fix_synctex(callback)
      local synctex_gz = get_synctex_path()
      if vim.fn.filereadable(synctex_gz) == 0 then
        if callback then callback() end
        return
      end

      local synctex = synctex_gz:gsub("%.gz$", "")
      local cmd = string.format(
        "gunzip -kf %s && sed -i -E 's|/mnt/([a-zA-Z])/|\\U\\1:/|g' %s && sed -i 's|/|\\\\|g' %s && gzip -f %s",
        vim.fn.shellescape(synctex_gz),
        vim.fn.shellescape(synctex),
        vim.fn.shellescape(synctex),
        vim.fn.shellescape(synctex)
      )
      vim.fn.jobstart({ "bash", "-c", cmd }, {
        on_exit = function(_, code)
          if code == 0 then
            vim.notify("Synctex 路径已修复", vim.log.levels.INFO)
          end
          if callback then callback() end
        end,
      })
    end

    -- 编译窗口管理
    local output_win = nil
    local qf_win = nil

    -- 打开编译输出并调整布局（复用已有窗口，防止 layout 抖动）
    local function setup_compile_layout()
      local cur_win = vim.api.nvim_get_current_win()

      local output_valid = output_win and vim.api.nvim_win_is_valid(output_win)
      local qf_valid = qf_win and vim.api.nvim_win_is_valid(qf_win)

      -- 两个窗口都还在，直接复用
      if output_valid and qf_valid then
        return
      end

      -- 只剩一个时，清理残留，统一重建
      for _, win in ipairs({ output_win, qf_win }) do
        if win and vim.api.nvim_win_is_valid(win) then
          pcall(vim.api.nvim_win_close, win, true)
        end
      end
      output_win = nil
      qf_win = nil

      -- 让 vimtex 打开输出窗口
      vim.cmd("VimtexCompileOutput")
      output_win = vim.api.nvim_get_current_win()

      -- 移动到底部，高度取 5% 屏幕高度与 4 行中的较大值
      vim.cmd("wincmd J")
      local h = math.max(4, math.floor(vim.o.lines * 0.05))
      vim.cmd("resize " .. h)
      vim.wo[output_win].winfixheight = true

      -- 在右侧创建 quickfix 窗口，同样高度
      vim.cmd("vsplit")
      vim.cmd("wincmd l")
      qf_win = vim.api.nvim_get_current_win()

      vim.cmd("enew")
      vim.bo.buftype = "nofile"
      vim.bo.bufhidden = "wipe"
      vim.bo.swapfile = false
      vim.cmd("resize " .. h)
      vim.wo[qf_win].winfixheight = true

      -- 返回原编辑窗口
      vim.api.nvim_set_current_win(cur_win)
    end

    -- 在右侧窗口显示 quickfix
    local function show_quickfix()
      if not qf_win or not vim.api.nvim_win_is_valid(qf_win) then
        return
      end

      local qf_bufnr = vim.fn.getqflist({ qfbufnr = 0 }).qfbufnr
      if qf_bufnr == 0 then
        -- 在 qf_win 内部打开 copen，避免创建新的全宽窗口
        vim.api.nvim_win_call(qf_win, function()
          vim.cmd("copen")
        end)
        qf_bufnr = vim.fn.getqflist({ qfbufnr = 0 }).qfbufnr
        -- copen 可能创建了新窗口，关掉它
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          if win ~= qf_win and win ~= output_win then
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.bo[buf].buftype == "quickfix" then
              pcall(vim.api.nvim_win_close, win, true)
              break
            end
          end
        end
      end

      if qf_bufnr ~= 0 then
        vim.api.nvim_win_set_buf(qf_win, qf_bufnr)
        -- 确保高度不变
        local h = math.max(4, math.floor(vim.o.lines * 0.05))
        vim.api.nvim_win_set_height(qf_win, h)
        vim.api.nvim_win_set_height(output_win, h)
      end
    end

    -- 编译开始：创建布局
    vim.api.nvim_create_autocmd("User", {
      pattern = "VimtexEventCompileStarted",
      callback = function()
        vim.notify("编译开始", vim.log.levels.INFO)
        setup_compile_layout()
      end,
    })

    -- 编译成功：显示 quickfix，修复 synctex，打开 PDF
    vim.api.nvim_create_autocmd("User", {
      pattern = "VimtexEventCompileSuccess",
      callback = function()
        show_quickfix()
        fix_synctex(open_pdf)
      end,
    })

    -- 编译失败：显示 quickfix
    vim.api.nvim_create_autocmd("User", {
      pattern = "VimtexEventCompileFailed",
      callback = function()
        vim.notify("编译失败", vim.log.levels.ERROR)
        show_quickfix()
      end,
    })

    -- 快捷键
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "tex",
      callback = function()
        vim.keymap.set("n", "<localleader>lv", forward_search, { buffer = true, desc = "SumatraPDF 正向搜索" })
      end,
    })
  end,

  keys = {
    { "<localleader>ls", "<cmd>VimtexCompileSS<cr>", desc = "Single shot compile", ft = "tex" },
    { "<localleader>lc", "<cmd>VimtexClean<cr>", desc = "Clean auxiliary files", ft = "tex" },
  },
}
