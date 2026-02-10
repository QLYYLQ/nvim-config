-- ~/.config/nvim/colors/ayanami.lua
-- 凌波丽配色方案 — 角色本体色卡版
--
-- 设计原则：分裂互补色调和 (split-complementary)
--   冷色区 (蓝/紫) → 代码结构: 关键字、函数、类型
--   暖色区 (红棕/玫瑰) → 字面量: 字符串、数字、常量 — 源自绫波的瞳色
--   中性区 (蓝灰) → UI 外观: 注释、边框、引导线
--
-- 色卡来源:
--   Rei Ayanami:   #848db8, #98473b, #f2eded, #d36c40, #304b40
--   Rei hair:      #5a82a6, #2c4d6b, #a7cce8, #4b2c6b, #e3f1ff
--   Rei deep:      #181f42, #262d53, #3c4366, #545a7c, #747994, #9da1b3
--   EVA-00:        #1d446c, #f1f1f1, #571a1a, #2986cc, #16537e

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "ayanami"
vim.o.background = "light"

-- =====================================================================
-- 调色板
-- =====================================================================
local p = {
  -- 背景
  bg            = "#f2eded", -- 绫波肤色浅粉白
  bg_alt        = "#f1f1f1", -- 零号机白
  bg_panel      = "#e3f1ff", -- 发色高光蓝白

  -- 前景
  fg            = "#1d446c", -- 深蓝正文 [8.2:1]
  fg_muted      = "#5a82a6", -- 次要文字 [3.2:1]
  fg_dim        = "#747994", -- 弱化文字 [3.7:1]
  comment       = "#848db8", -- 蓝灰注释 [2.7:1]

  -- 编辑器 UI
  line_nr       = "#848db8",
  line_nr_cur   = "#4b2c6b",
  cursorline_bg = "#e3f1ff",
  selection_bg  = "#a7cce8",
  indent_guide  = "#d4d6e0", -- 缩进引导线（微弱）
  indent_active = "#9da1b3", -- 活动作用域缩进

  -- 语法: 冷色调（代码结构）
  keyword       = "#4b2c6b", -- 紫蓝：关键字 [9.5:1]
  conditional   = "#545a7c", -- 深蓝灰：控制流 [5.6:1]
  func          = "#2574b0", -- 蓝：函数名 [4.7:1]
  identifier    = "#1d446c", -- 深蓝：变量名 [8.2:1]
  type          = "#16537e", -- 更深蓝：类型名 [6.8:1]
  builtin       = "#2574b0", -- 蓝：内置函数
  operator      = "#304b40", -- 深青绿：运算符 [7.8:1]
  namespace     = "#3c4366", -- 炭蓝：模块/命名空间 [7.1:1]
  decorator     = "#545a7c", -- 深蓝灰：装饰器 [5.6:1]

  -- 语法: 暖色调（字面量 — 绫波瞳色）
  string        = "#8b4049", -- 深玫瑰：字符串 [5.3:1]
  number        = "#9c5640", -- 红棕：数字 [4.6:1]
  constant      = "#98473b", -- 瞳色红棕：常量 [5.1:1]
  regex         = "#7a3b52", -- 深玫瑰：正则 [6.4:1]
  escape        = "#6b3040", -- 暗玫瑰：转义字符 [7.5:1]

  -- 诊断
  error         = "#571a1a", -- 深红 [11.5:1]
  warning       = "#d36c40", -- 橙红（图标用）[3.0:1]
  warning_text  = "#b35a32", -- 深橙（文字用）[4.8:1]
  info          = "#2986cc", -- 蓝
  hint          = "#304b40", -- 深青绿

  -- Diff / Git
  diff_add      = "#304b40",
  diff_change   = "#2986cc",
  diff_delete   = "#571a1a",
  diff_add_bg   = "#e0ede6", -- 柔绿背景
  diff_change_bg = "#dde8f4", -- 柔蓝背景
  diff_delete_bg = "#f0e0e0", -- 柔粉背景

  git_add       = "#304b40",
  git_change    = "#2986cc",
  git_delete    = "#571a1a",

  -- UI 元素
  statusline_bg     = "#f1f1f1",
  statusline_fg     = "#1d446c",
  statusline_fg_dim = "#5a82a6",

  pmenu_bg      = "#e3f1ff",
  pmenu_sel     = "#a7cce8",
  border        = "#9da1b3", -- 柔蓝灰边框
  border_focus  = "#525252", -- 聚焦边框

  -- 搜索（蓝色调取代黄色）
  search_bg     = "#c8d5e8", -- 钢蓝洗
  search_fg     = "#1d446c", -- 深蓝
  incsearch_bg  = "#9AA3D2", -- 发色中间调紫蓝
  incsearch_fg  = "#000000", -- 黑色

  -- 附加 UI
  match_paren_bg = "#c8d5e8",
  folded_bg     = "#e8ecf4",
  folded_fg     = "#545a7c",
  title         = "#4b2c6b", -- 标题用紫色

  -- 特殊
  none          = "NONE",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- =====================================================================
-- 基础编辑器界面
-- =====================================================================

hi("Normal",       { fg = p.fg, bg = p.bg })
hi("NormalNC",     { fg = p.fg_muted, bg = p.bg })
hi("NormalFloat",  { fg = p.fg, bg = p.bg_panel })
hi("FloatBorder",  { fg = p.border, bg = p.bg_panel })
hi("FloatTitle",   { fg = p.title, bg = p.bg_panel, bold = true })

hi("Comment",      { fg = p.comment, italic = true })

hi("LineNr",       { fg = p.line_nr, bg = p.bg })
hi("CursorLine",   { bg = p.cursorline_bg })
hi("CursorLineNr", { fg = p.line_nr_cur, bg = p.cursorline_bg, bold = true })
hi("CursorColumn", { bg = p.cursorline_bg })

hi("Visual",       { bg = p.selection_bg })
hi("VisualNOS",    { bg = p.selection_bg })
hi("ColorColumn",  { bg = p.bg_alt })
hi("SignColumn",   { bg = p.bg })

hi("VertSplit",    { fg = p.border, bg = p.bg_alt })
hi("WinSeparator", { fg = p.border, bg = p.bg_alt })

-- 光标
hi("Cursor",       { reverse = true })
hi("lCursor",      { reverse = true })
hi("CursorIM",     { reverse = true })
hi("TermCursor",   { reverse = true })
hi("TermCursorNC", { fg = p.fg_dim })

-- 标签页
hi("TabLine",      { fg = p.fg_muted, bg = p.bg_alt })
hi("TabLineFill",  { bg = p.bg_alt })
hi("TabLineSel",   { fg = p.fg, bg = p.bg, bold = true })
hi("WinBar",       { fg = p.fg_muted, bg = p.bg })
hi("WinBarNC",     { fg = p.fg_dim, bg = p.bg })

-- 折叠
hi("Folded",       { fg = p.folded_fg, bg = p.folded_bg })
hi("FoldColumn",   { fg = p.fg_dim, bg = p.bg })

-- 匹配括号
hi("MatchParen",   { bg = p.match_paren_bg, bold = true })

-- 消息
hi("ErrorMsg",     { fg = p.error, bold = true })
hi("WarningMsg",   { fg = p.warning_text })
hi("ModeMsg",      { fg = p.fg, bold = true })
hi("MoreMsg",      { fg = p.hint })
hi("Question",     { fg = p.info })
hi("MsgArea",      { fg = p.fg, bg = p.bg })
hi("MsgSeparator", { fg = p.border, bg = p.bg_alt })

-- 杂项
hi("NonText",      { fg = p.indent_guide })
hi("EndOfBuffer",  { fg = p.bg })
hi("Conceal",      { fg = p.fg_dim })
hi("Directory",    { fg = p.func })
hi("Title",        { fg = p.title, bold = true })
hi("SpecialKey",   { fg = p.fg_dim })
hi("Whitespace",   { fg = p.indent_guide })
hi("WildMenu",     { fg = p.fg, bg = p.pmenu_sel, bold = true })

-- 拼写检查
hi("SpellBad",     { undercurl = true, sp = p.error })
hi("SpellCap",     { undercurl = true, sp = p.warning })
hi("SpellRare",    { undercurl = true, sp = p.info })
hi("SpellLocal",   { undercurl = true, sp = p.hint })

-- =====================================================================
-- 状态栏
-- =====================================================================

hi("StatusLine",   { fg = p.statusline_fg, bg = p.statusline_bg })
hi("StatusLineNC", { fg = p.statusline_fg_dim, bg = p.statusline_bg })

-- =====================================================================
-- 补全菜单
-- =====================================================================

hi("Pmenu",        { fg = p.fg_muted, bg = p.pmenu_bg })
hi("PmenuSel",     { fg = p.fg, bg = p.pmenu_sel, bold = true })
hi("PmenuSbar",    { bg = p.bg_alt })
hi("PmenuThumb",   { bg = p.pmenu_sel })
hi("PmenuKind",    { fg = p.func, bg = p.pmenu_bg })
hi("PmenuKindSel", { fg = p.func, bg = p.pmenu_sel })
hi("PmenuExtra",   { fg = p.fg_dim, bg = p.pmenu_bg })
hi("PmenuExtraSel", { fg = p.fg_dim, bg = p.pmenu_sel })

-- =====================================================================
-- 搜索
-- =====================================================================

hi("Search",       { fg = p.search_fg, bg = p.search_bg })
hi("IncSearch",    { fg = p.incsearch_fg, bg = p.incsearch_bg, bold = true })
hi("CurSearch",    { fg = p.incsearch_fg, bg = p.incsearch_bg, bold = true })
hi("Substitute",   { fg = p.bg, bg = p.error })

-- Quickfix
hi("qfFileName",   { fg = p.func })
hi("qfLineNr",     { fg = p.number })

-- =====================================================================
-- 传统语法高亮 (Vim legacy groups)
-- =====================================================================

hi("Identifier",   { fg = p.identifier })
hi("Function",     { fg = p.func })
hi("Constant",     { fg = p.constant })
hi("String",       { fg = p.string })
hi("Character",    { fg = p.string })
hi("Number",       { fg = p.number })
hi("Boolean",      { fg = p.number })
hi("Float",        { fg = p.number })

hi("Statement",    { fg = p.keyword })
hi("Keyword",      { fg = p.keyword })
hi("Conditional",  { fg = p.conditional })
hi("Repeat",       { fg = p.conditional })
hi("Label",        { fg = p.keyword })
hi("Operator",     { fg = p.operator })
hi("Exception",    { fg = p.conditional })

hi("PreProc",      { fg = p.builtin })
hi("Include",      { fg = p.builtin })
hi("Define",       { fg = p.builtin })
hi("Macro",        { fg = p.builtin })
hi("PreCondit",    { fg = p.builtin })

hi("Type",         { fg = p.type })
hi("StorageClass", { fg = p.type })
hi("Structure",    { fg = p.type })
hi("Typedef",      { fg = p.type })

hi("Special",      { fg = p.constant })
hi("SpecialChar",  { fg = p.escape })
hi("Tag",          { fg = p.constant })
hi("Delimiter",    { fg = p.fg_muted })
hi("SpecialComment", { fg = p.comment, italic = true })
hi("Debug",        { fg = p.warning_text })

hi("Underlined",   { underline = true })
hi("Bold",         { bold = true })
hi("Italic",       { italic = true })

hi("Todo",         { fg = p.info, bg = p.bg_panel, bold = true })

-- =====================================================================
-- TreeSitter 语法高亮
-- =====================================================================

-- 标识符
hi("@variable",                { fg = p.fg })
hi("@variable.builtin",        { fg = p.builtin, italic = true })
hi("@variable.parameter",      { fg = p.fg, italic = true })
hi("@variable.parameter.builtin", { fg = p.fg, italic = true })
hi("@variable.member",         { fg = p.fg })

hi("@constant",                { fg = p.constant })
hi("@constant.builtin",        { fg = p.constant, bold = true })
hi("@constant.macro",          { fg = p.constant })

hi("@module",                  { fg = p.namespace })
hi("@module.builtin",          { fg = p.namespace, italic = true })
hi("@label",                   { fg = p.keyword })

-- 字面量
hi("@string",                  { fg = p.string })
hi("@string.documentation",    { fg = p.string, italic = true })
hi("@string.regex",            { fg = p.regex })
hi("@string.escape",           { fg = p.escape })
hi("@string.special",          { fg = p.escape })
hi("@string.special.symbol",   { fg = p.constant })
hi("@string.special.url",      { fg = p.func, underline = true })
hi("@string.special.path",     { fg = p.func })

hi("@character",               { fg = p.string })
hi("@character.special",       { fg = p.escape })

hi("@number",                  { fg = p.number })
hi("@number.float",            { fg = p.number })

hi("@boolean",                 { fg = p.number, bold = true })

-- 类型
hi("@type",                    { fg = p.type })
hi("@type.builtin",            { fg = p.type, italic = true })
hi("@type.definition",         { fg = p.type, bold = true })
hi("@type.qualifier",          { fg = p.keyword })

hi("@attribute",               { fg = p.decorator })
hi("@attribute.builtin",       { fg = p.decorator, italic = true })
hi("@property",                { fg = p.fg })

-- 函数
hi("@function",                { fg = p.func })
hi("@function.builtin",        { fg = p.builtin })
hi("@function.call",           { fg = p.func })
hi("@function.macro",          { fg = p.builtin })
hi("@function.method",         { fg = p.func })
hi("@function.method.call",    { fg = p.func })

hi("@constructor",             { fg = p.type })

-- 关键字
hi("@keyword",                 { fg = p.keyword })
hi("@keyword.coroutine",       { fg = p.keyword, italic = true })
hi("@keyword.function",        { fg = p.keyword })
hi("@keyword.operator",        { fg = p.operator })
hi("@keyword.import",          { fg = p.builtin })
hi("@keyword.type",            { fg = p.keyword })
hi("@keyword.modifier",        { fg = p.keyword, italic = true })
hi("@keyword.repeat",          { fg = p.conditional })
hi("@keyword.return",          { fg = p.keyword, bold = true })
hi("@keyword.debug",           { fg = p.warning_text })
hi("@keyword.exception",       { fg = p.conditional })
hi("@keyword.conditional",     { fg = p.conditional })
hi("@keyword.conditional.ternary", { fg = p.operator })
hi("@keyword.directive",       { fg = p.builtin })
hi("@keyword.directive.define", { fg = p.builtin })

-- 标点
hi("@punctuation.bracket",     { fg = p.fg_muted })
hi("@punctuation.delimiter",   { fg = p.fg_muted })
hi("@punctuation.special",     { fg = p.operator })

-- 注释
hi("@comment",                 { fg = p.comment, italic = true })
hi("@comment.documentation",   { fg = p.comment, italic = true })
hi("@comment.error",           { fg = p.error, bold = true })
hi("@comment.warning",         { fg = p.warning_text, bold = true })
hi("@comment.todo",            { fg = p.info, bold = true })
hi("@comment.note",            { fg = p.hint, bold = true })

-- 标记 (Markdown, LaTeX)
hi("@markup.strong",           { bold = true })
hi("@markup.italic",           { italic = true })
hi("@markup.strikethrough",    { strikethrough = true })
hi("@markup.underline",        { underline = true })
hi("@markup.heading",          { fg = p.keyword, bold = true })
hi("@markup.heading.1",        { fg = p.keyword, bold = true })
hi("@markup.heading.2",        { fg = p.type, bold = true })
hi("@markup.heading.3",        { fg = p.func, bold = true })
hi("@markup.heading.4",        { fg = p.conditional, bold = true })
hi("@markup.heading.5",        { fg = p.fg_muted, bold = true })
hi("@markup.heading.6",        { fg = p.comment, bold = true })
hi("@markup.quote",            { fg = p.fg_muted, italic = true })
hi("@markup.math",             { fg = p.number })
hi("@markup.link",             { fg = p.func, underline = true })
hi("@markup.link.label",       { fg = p.func })
hi("@markup.link.url",         { fg = p.fg_muted, underline = true })
hi("@markup.raw",              { fg = p.constant })
hi("@markup.raw.block",        { fg = p.fg })
hi("@markup.list",             { fg = p.operator })
hi("@markup.list.checked",     { fg = p.hint })
hi("@markup.list.unchecked",   { fg = p.fg_muted })

-- 标签 (HTML/JSX)
hi("@tag",                     { fg = p.keyword })
hi("@tag.attribute",           { fg = p.func, italic = true })
hi("@tag.delimiter",           { fg = p.fg_muted })
hi("@tag.builtin",             { fg = p.keyword, italic = true })

-- diff
hi("@diff.plus",               { fg = p.diff_add })
hi("@diff.minus",              { fg = p.diff_delete })
hi("@diff.delta",              { fg = p.diff_change })

-- =====================================================================
-- LSP 语义令牌
-- =====================================================================

hi("@lsp.type.class",          { fg = p.type })
hi("@lsp.type.decorator",      { fg = p.decorator })
hi("@lsp.type.enum",           { fg = p.type })
hi("@lsp.type.enumMember",     { fg = p.constant })
hi("@lsp.type.function",       { fg = p.func })
hi("@lsp.type.interface",      { fg = p.type, italic = true })
hi("@lsp.type.macro",          { fg = p.builtin })
hi("@lsp.type.method",         { fg = p.func })
hi("@lsp.type.namespace",      { fg = p.namespace })
hi("@lsp.type.parameter",      { fg = p.fg, italic = true })
hi("@lsp.type.property",       { fg = p.fg })
hi("@lsp.type.struct",         { fg = p.type })
hi("@lsp.type.type",           { fg = p.type })
hi("@lsp.type.typeParameter",  { fg = p.type, italic = true })
hi("@lsp.type.variable",       { fg = p.fg })

hi("@lsp.mod.deprecated",      { strikethrough = true })
hi("@lsp.mod.readonly",        { italic = true })
hi("@lsp.mod.defaultLibrary",  { link = "@variable.builtin" })

-- =====================================================================
-- 诊断 / LSP
-- =====================================================================

hi("DiagnosticError",          { fg = p.error })
hi("DiagnosticWarn",           { fg = p.warning })
hi("DiagnosticInfo",           { fg = p.info })
hi("DiagnosticHint",           { fg = p.hint })

hi("DiagnosticVirtualTextError", { fg = p.error, bg = p.diff_delete_bg })
hi("DiagnosticVirtualTextWarn",  { fg = p.warning_text, bg = "#f0ebe4" })
hi("DiagnosticVirtualTextInfo",  { fg = p.info, bg = p.diff_change_bg })
hi("DiagnosticVirtualTextHint",  { fg = p.hint, bg = p.diff_add_bg })

hi("DiagnosticUnderlineError", { undercurl = true, sp = p.error })
hi("DiagnosticUnderlineWarn",  { undercurl = true, sp = p.warning })
hi("DiagnosticUnderlineInfo",  { undercurl = true, sp = p.info })
hi("DiagnosticUnderlineHint",  { undercurl = true, sp = p.hint })

hi("DiagnosticSignError",     { fg = p.error })
hi("DiagnosticSignWarn",      { fg = p.warning })
hi("DiagnosticSignInfo",      { fg = p.info })
hi("DiagnosticSignHint",      { fg = p.hint })

hi("DiagnosticFloatingError",  { fg = p.error })
hi("DiagnosticFloatingWarn",   { fg = p.warning_text })
hi("DiagnosticFloatingInfo",   { fg = p.info })
hi("DiagnosticFloatingHint",   { fg = p.hint })

hi("LspReferenceText",        { bg = p.search_bg })
hi("LspReferenceRead",        { bg = p.search_bg })
hi("LspReferenceWrite",       { bg = p.search_bg, bold = true })
hi("LspSignatureActiveParameter", { bg = p.pmenu_sel, bold = true })
hi("LspCodeLens",             { fg = p.fg_dim })
hi("LspInlayHint",            { fg = p.fg_dim, bg = p.bg_alt, italic = true })

-- =====================================================================
-- Diff / Git
-- =====================================================================

hi("DiffAdd",          { bg = p.diff_add_bg })
hi("DiffChange",       { bg = p.diff_change_bg })
hi("DiffDelete",       { bg = p.diff_delete_bg })
hi("DiffText",         { bg = p.selection_bg, bold = true })

hi("GitSignsAdd",      { fg = p.git_add })
hi("GitSignsChange",   { fg = p.git_change })
hi("GitSignsDelete",   { fg = p.git_delete })
hi("GitSignsAddLn",    { bg = p.diff_add_bg })
hi("GitSignsChangeLn", { bg = p.diff_change_bg })
hi("GitSignsDeleteLn", { bg = p.diff_delete_bg })
hi("GitSignsAddInline",    { bg = p.diff_add_bg, bold = true })
hi("GitSignsChangeInline", { bg = p.diff_change_bg, bold = true })
hi("GitSignsDeleteInline", { bg = p.diff_delete_bg, strikethrough = true })

-- =====================================================================
-- Noice.nvim（消息/命令行 UI）
-- =====================================================================

-- 命令行
hi("NoiceCmdline",             { fg = p.fg, bg = p.bg })
hi("NoiceCmdlineIcon",         { fg = p.func })
hi("NoiceCmdlinePrompt",       { fg = p.title, bold = true })
hi("NoiceCmdlinePopup",        { fg = p.fg, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorder",  { fg = p.border, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitle",   { fg = p.title, bg = p.bg_panel, bold = true })

-- 命令行类型特定图标和边框
hi("NoiceCmdlineIconCmdline",  { fg = p.func })
hi("NoiceCmdlineIconSearch",   { fg = p.constant })
hi("NoiceCmdlineIconFilter",   { fg = p.warning_text })
hi("NoiceCmdlineIconHelp",     { fg = p.hint })
hi("NoiceCmdlineIconLua",      { fg = p.func })
hi("NoiceCmdlineIconCalculator", { fg = p.number })
hi("NoiceCmdlineIconInput",    { fg = p.fg })
hi("NoiceCmdlineIconIncRename", { fg = p.string })

hi("NoiceCmdlinePopupBorderCmdline",  { fg = p.func, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderSearch",   { fg = p.constant, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderFilter",   { fg = p.warning_text, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderHelp",     { fg = p.hint, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderLua",      { fg = p.func, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderCalculator", { fg = p.number, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderInput",    { fg = p.fg_muted, bg = p.bg_panel })
hi("NoiceCmdlinePopupBorderIncRename", { fg = p.string, bg = p.bg_panel })

hi("NoiceCmdlinePopupTitleCmdline",   { fg = p.func, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleSearch",    { fg = p.constant, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleFilter",    { fg = p.warning_text, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleHelp",      { fg = p.hint, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleLua",       { fg = p.func, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleCalculator", { fg = p.number, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleInput",     { fg = p.fg_muted, bg = p.bg_panel })
hi("NoiceCmdlinePopupTitleIncRename", { fg = p.string, bg = p.bg_panel })

-- 确认对话框
hi("NoiceConfirm",             { fg = p.fg, bg = p.bg_panel })
hi("NoiceConfirmBorder",       { fg = p.border, bg = p.bg_panel })

-- 光标
hi("NoiceCursor",              { link = "Cursor" })

-- Mini 消息区
hi("NoiceMini",                { fg = p.fg, bg = p.bg_alt })

-- 弹出窗口
hi("NoicePopup",               { fg = p.fg, bg = p.bg_panel })
hi("NoicePopupBorder",         { fg = p.border, bg = p.bg_panel })

-- 分割窗口
hi("NoiceSplit",               { fg = p.fg, bg = p.bg_panel })
hi("NoiceSplitBorder",         { fg = p.border, bg = p.bg_panel })

-- 虚拟文本
hi("NoiceVirtualText",         { fg = p.info })

-- 格式化 / 消息内容
hi("NoiceFormatEvent",         { fg = p.fg_dim })
hi("NoiceFormatKind",          { fg = p.fg_dim })
hi("NoiceFormatDate",          { fg = p.constant })
hi("NoiceFormatConfirm",       { bg = p.cursorline_bg })
hi("NoiceFormatConfirmDefault", { bg = p.selection_bg })
hi("NoiceFormatTitle",         { fg = p.title, bold = true })

-- 消息级别
hi("NoiceFormatLevelDebug",    { fg = p.fg_dim })
hi("NoiceFormatLevelTrace",    { fg = p.fg_dim })
hi("NoiceFormatLevelOff",      { fg = p.fg_dim })
hi("NoiceFormatLevelInfo",     { fg = p.info })
hi("NoiceFormatLevelWarn",     { fg = p.warning_text })
hi("NoiceFormatLevelError",    { fg = p.error })

-- 进度条
hi("NoiceFormatProgressDone",  { fg = p.search_fg, bg = p.search_bg })
hi("NoiceFormatProgressTodo",  { bg = p.cursorline_bg })

-- LSP 进度
hi("NoiceLspProgressSpinner",  { fg = p.func })
hi("NoiceLspProgressTitle",    { fg = p.fg_dim })
hi("NoiceLspProgressClient",   { fg = p.title, bold = true })

-- 弹出菜单
hi("NoicePopupmenu",           { fg = p.fg_muted, bg = p.pmenu_bg })
hi("NoicePopupmenuBorder",     { fg = p.border, bg = p.pmenu_bg })
hi("NoicePopupmenuMatch",      { fg = p.constant, bold = true })
hi("NoicePopupmenuSelected",   { fg = p.fg, bg = p.pmenu_sel, bold = true })
hi("NoiceScrollbar",           { bg = p.bg_alt })
hi("NoiceScrollbarThumb",      { bg = p.pmenu_sel })

-- 补全项
hi("NoiceCompletionItemWord",  { fg = p.fg })
hi("NoiceCompletionItemMenu",  { fg = p.fg_dim })
hi("NoiceCompletionItemKindDefault", { fg = p.constant })
hi("NoiceCompletionItemKindClass",       { fg = p.type })
hi("NoiceCompletionItemKindColor",       { fg = p.string })
hi("NoiceCompletionItemKindConstant",    { fg = p.constant })
hi("NoiceCompletionItemKindConstructor", { fg = p.type })
hi("NoiceCompletionItemKindEnum",        { fg = p.type })
hi("NoiceCompletionItemKindEnumMember",  { fg = p.constant })
hi("NoiceCompletionItemKindField",       { fg = p.fg })
hi("NoiceCompletionItemKindFile",        { fg = p.fg })
hi("NoiceCompletionItemKindFolder",      { fg = p.func })
hi("NoiceCompletionItemKindFunction",    { fg = p.func })
hi("NoiceCompletionItemKindInterface",   { fg = p.type })
hi("NoiceCompletionItemKindKeyword",     { fg = p.keyword })
hi("NoiceCompletionItemKindMethod",      { fg = p.func })
hi("NoiceCompletionItemKindModule",      { fg = p.namespace })
hi("NoiceCompletionItemKindProperty",    { fg = p.fg })
hi("NoiceCompletionItemKindSnippet",     { fg = p.constant })
hi("NoiceCompletionItemKindStruct",      { fg = p.type })
hi("NoiceCompletionItemKindText",        { fg = p.fg })
hi("NoiceCompletionItemKindUnit",        { fg = p.number })
hi("NoiceCompletionItemKindValue",       { fg = p.number })
hi("NoiceCompletionItemKindVariable",    { fg = p.fg })

-- =====================================================================
-- Snacks.nvim（LazyVim 工具层）
-- =====================================================================

hi("SnacksIndent",             { fg = p.indent_guide })
hi("SnacksIndentScope",        { fg = p.indent_active })
hi("SnacksDashboardHeader",    { fg = p.keyword })
hi("SnacksDashboardIcon",      { fg = p.func })
hi("SnacksDashboardKey",       { fg = p.constant })
hi("SnacksDashboardDesc",      { fg = p.fg_muted })
hi("SnacksDashboardFooter",    { fg = p.comment, italic = true })
hi("SnacksNotifierInfo",       { fg = p.info })
hi("SnacksNotifierWarn",       { fg = p.warning_text })
hi("SnacksNotifierError",      { fg = p.error })
hi("SnacksNotifierDebug",      { fg = p.fg_dim })
hi("SnacksNotifierTrace",      { fg = p.comment })

-- =====================================================================
-- Lazy.nvim（插件管理器）
-- =====================================================================

hi("LazyH1",            { fg = p.bg, bg = p.keyword, bold = true })
hi("LazyH2",            { fg = p.keyword, bold = true })
hi("LazyButton",        { fg = p.fg, bg = p.bg_alt })
hi("LazyButtonActive",  { fg = p.bg, bg = p.func, bold = true })
hi("LazyComment",       { fg = p.comment })
hi("LazyDimmed",        { fg = p.fg_dim })
hi("LazyProp",          { fg = p.fg_muted })
hi("LazyValue",         { fg = p.string })
hi("LazyUrl",           { fg = p.func, underline = true })
hi("LazyCommit",        { fg = p.constant })
hi("LazyReasonPlugin",  { fg = p.func })
hi("LazyReasonEvent",   { fg = p.number })
hi("LazyReasonStart",   { fg = p.hint })
hi("LazyReasonFt",      { fg = p.type })
hi("LazyReasonCmd",     { fg = p.keyword })
hi("LazyReasonKeys",    { fg = p.constant })
hi("LazySpecial",       { fg = p.func })
hi("LazyProgressDone",  { fg = p.hint })
hi("LazyProgressTodo",  { fg = p.fg_dim })

-- =====================================================================
-- which-key
-- =====================================================================

hi("WhichKey",           { fg = p.keyword })
hi("WhichKeyGroup",      { fg = p.func })
hi("WhichKeyDesc",       { fg = p.fg })
hi("WhichKeySeparator",  { fg = p.comment })
hi("WhichKeyValue",      { fg = p.fg_muted })
hi("WhichKeyFloat",      { bg = p.bg_panel })
hi("WhichKeyBorder",     { fg = p.border, bg = p.bg_panel })

-- =====================================================================
-- Telescope
-- =====================================================================

hi("TelescopeNormal",         { fg = p.fg, bg = p.bg_panel })
hi("TelescopeBorder",         { fg = p.border, bg = p.bg_panel })
hi("TelescopeTitle",          { fg = p.title, bold = true })
hi("TelescopePromptNormal",   { fg = p.fg, bg = p.bg_alt })
hi("TelescopePromptBorder",   { fg = p.border, bg = p.bg_alt })
hi("TelescopePromptPrefix",   { fg = p.func })
hi("TelescopePromptTitle",    { fg = p.title, bold = true })
hi("TelescopeSelection",      { bg = p.selection_bg })
hi("TelescopeSelectionCaret", { fg = p.keyword })
hi("TelescopeMatching",       { fg = p.constant, bold = true })
hi("TelescopeResultsTitle",   { fg = p.title })
hi("TelescopePreviewTitle",   { fg = p.title })
hi("TelescopePreviewNormal",  { fg = p.fg, bg = p.bg_panel })
hi("TelescopePreviewBorder",  { fg = p.border, bg = p.bg_panel })

-- =====================================================================
-- Flash.nvim（跳转）
-- =====================================================================

hi("FlashLabel",    { fg = p.bg, bg = p.keyword, bold = true })
hi("FlashMatch",    { fg = p.fg, bg = p.search_bg })
hi("FlashCurrent",  { fg = p.fg, bg = p.incsearch_bg })
hi("FlashBackdrop", { fg = p.fg_dim })

-- =====================================================================
-- Trouble.nvim（诊断面板）
-- =====================================================================

hi("TroubleNormal",   { fg = p.fg, bg = p.bg_panel })
hi("TroubleText",     { fg = p.fg })
hi("TroubleCount",    { fg = p.constant, bold = true })
hi("TroubleFile",     { fg = p.func })
hi("TroubleFoldIcon", { fg = p.fg_muted })
hi("TroubleLocation", { fg = p.fg_dim })

-- =====================================================================
-- 补全引擎 (nvim-cmp / blink.cmp)
-- =====================================================================

hi("CmpItemAbbr",              { fg = p.fg })
hi("CmpItemAbbrMatch",         { fg = p.func, bold = true })
hi("CmpItemAbbrMatchFuzzy",    { fg = p.func })
hi("CmpItemAbbrDeprecated",    { fg = p.fg_dim, strikethrough = true })
hi("CmpItemKindText",          { fg = p.fg })
hi("CmpItemKindMethod",        { fg = p.func })
hi("CmpItemKindFunction",      { fg = p.func })
hi("CmpItemKindConstructor",   { fg = p.type })
hi("CmpItemKindField",         { fg = p.fg })
hi("CmpItemKindVariable",      { fg = p.fg })
hi("CmpItemKindClass",         { fg = p.type })
hi("CmpItemKindInterface",     { fg = p.type })
hi("CmpItemKindModule",        { fg = p.namespace })
hi("CmpItemKindProperty",      { fg = p.fg })
hi("CmpItemKindKeyword",       { fg = p.keyword })
hi("CmpItemKindSnippet",       { fg = p.constant })
hi("CmpItemKindColor",         { fg = p.string })
hi("CmpItemKindFile",          { fg = p.fg })
hi("CmpItemKindFolder",        { fg = p.func })
hi("CmpItemKindEnum",          { fg = p.type })
hi("CmpItemKindEnumMember",    { fg = p.constant })
hi("CmpItemKindConstant",      { fg = p.constant })
hi("CmpItemKindStruct",        { fg = p.type })
hi("CmpItemKindOperator",      { fg = p.operator })
hi("CmpItemKindTypeParameter", { fg = p.type })
hi("CmpItemKindValue",         { fg = p.number })
hi("CmpItemKindUnit",          { fg = p.number })
hi("CmpItemKindReference",     { fg = p.constant })
hi("CmpItemKindEvent",         { fg = p.number })

-- =====================================================================
-- Mini.icons
-- =====================================================================

hi("MiniIconsRed",     { fg = p.error })
hi("MiniIconsOrange",  { fg = p.warning })
hi("MiniIconsYellow",  { fg = p.number })
hi("MiniIconsGreen",   { fg = p.hint })
hi("MiniIconsCyan",    { fg = p.info })
hi("MiniIconsBlue",    { fg = p.func })
hi("MiniIconsPurple",  { fg = p.keyword })
hi("MiniIconsGrey",    { fg = p.fg_dim })
hi("MiniIconsAzure",   { fg = p.info })

-- =====================================================================
-- Multicursor.nvim
-- =====================================================================

hi("MultiCursorCursor",         { reverse = true })
hi("MultiCursorVisual",         { bg = p.selection_bg })
hi("MultiCursorSign",           { fg = p.fg_dim })
hi("MultiCursorMatchPreview",   { bg = p.search_bg })
hi("MultiCursorDisabledCursor", { fg = p.fg_dim, reverse = true })
hi("MultiCursorDisabledVisual", { bg = p.selection_bg })
hi("MultiCursorDisabledSign",   { fg = p.fg_dim })

-- =====================================================================
-- Obsidian.nvim
-- =====================================================================

hi("ObsidianRefText",      { fg = p.func, underline = true })
hi("ObsidianTag",          { fg = p.constant, italic = true })
hi("ObsidianExtLinkIcon",  { fg = p.fg_muted })

-- =====================================================================
-- VimTeX
-- =====================================================================

hi("texCmd",          { fg = p.keyword })
hi("texCmdEnv",       { fg = p.keyword, bold = true })
hi("texCmdPart",      { fg = p.keyword, bold = true })
hi("texEnvArgName",   { fg = p.type })
hi("texArg",          { fg = p.fg })
hi("texOpt",          { fg = p.fg_muted })
hi("texMathZone",     { fg = p.number })
hi("texMathDelim",    { fg = p.fg_muted })
hi("texRefArg",       { fg = p.func, underline = true })
hi("texCiteArg",      { fg = p.constant })
hi("texPartArgTitle", { fg = p.title, bold = true })
hi("texFileArg",      { fg = p.string })
hi("texComment",      { fg = p.comment, italic = true })
