-- Colorscheme "bark" — genere a partir de colors.toml (palette bark / base16)
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "bark"

local c = {
  bg = "#101010",
  bg_dark = "#0a0a0a",
  bg_darker = "#050505",
  bg_light = "#202020",
  selection = "#2b2b2b",
  fg = "#d0d0d0",
  fg_dark = "#505050",
  fg_light = "#b0b0b0",
  fg_bright = "#e0e0e0",
  muted = "#505050",
  red = "#ab4642",
  yellow = "#f7ca88",
  orange = "#d18865",
  green = "#a1b56c",
  cyan = "#86c1b9",
  blue = "#7cafc2",
  magenta = "#ba8baf",
  brown = "#5e2b29",
  accent = "#7cafc2",
  none = "NONE",
}

local hi = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- UI
hi("Normal", { fg = c.fg, bg = c.bg })
hi("NormalFloat", { fg = c.fg, bg = c.bg_dark })
hi("NormalNC", { fg = c.fg, bg = c.bg })
hi("FloatBorder", { fg = c.muted, bg = c.bg_dark })
hi("SignColumn", { fg = c.fg, bg = c.bg })
hi("LineNr", { fg = c.fg_dark })
hi("CursorLineNr", { fg = c.yellow, bold = true })
hi("CursorLine", { bg = c.bg_light })
hi("CursorColumn", { bg = c.bg_light })
hi("ColorColumn", { bg = c.bg_light })
hi("Visual", { bg = c.selection })
hi("VisualNOS", { bg = c.selection })
hi("Search", { fg = c.bg, bg = c.yellow })
hi("IncSearch", { fg = c.bg, bg = c.orange })
hi("CurSearch", { link = "IncSearch" })
hi("Pmenu", { fg = c.fg, bg = c.bg_dark })
hi("PmenuSel", { fg = c.bg, bg = c.accent })
hi("PmenuSbar", { bg = c.bg_light })
hi("PmenuThumb", { bg = c.muted })
hi("StatusLine", { fg = c.fg, bg = c.bg_dark })
hi("StatusLineNC", { fg = c.fg_dark, bg = c.bg_dark })
hi("WinSeparator", { fg = c.selection })
hi("VertSplit", { fg = c.selection })
hi("TabLine", { fg = c.fg_dark, bg = c.bg_dark })
hi("TabLineFill", { bg = c.bg_dark })
hi("TabLineSel", { fg = c.fg_bright, bg = c.bg })
hi("Title", { fg = c.blue, bold = true })
hi("Directory", { fg = c.blue })
hi("MatchParen", { fg = c.orange, bold = true, underline = true })
hi("NonText", { fg = c.fg_dark })
hi("Whitespace", { fg = c.fg_dark })
hi("EndOfBuffer", { fg = c.bg })
hi("Folded", { fg = c.fg_dark, bg = c.bg_dark })
hi("FoldColumn", { fg = c.fg_dark })

-- Diagnostics
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.yellow })
hi("DiagnosticInfo", { fg = c.cyan })
hi("DiagnosticHint", { fg = c.blue })
hi("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.cyan })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.blue })

-- Diff
hi("DiffAdd", { fg = c.green, bg = c.none })
hi("DiffChange", { fg = c.yellow, bg = c.none })
hi("DiffDelete", { fg = c.red, bg = c.none })
hi("DiffText", { fg = c.blue, bg = c.none })

-- Syntax
hi("Comment", { fg = c.fg_dark, italic = true })
hi("Constant", { fg = c.orange })
hi("String", { fg = c.green })
hi("Character", { fg = c.green })
hi("Number", { fg = c.orange })
hi("Boolean", { fg = c.orange })
hi("Float", { fg = c.orange })
hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.blue })
hi("Statement", { fg = c.magenta })
hi("Conditional", { fg = c.magenta })
hi("Repeat", { fg = c.magenta })
hi("Label", { fg = c.magenta })
hi("Operator", { fg = c.fg_light })
hi("Keyword", { fg = c.magenta })
hi("Exception", { fg = c.magenta })
hi("PreProc", { fg = c.cyan })
hi("Include", { fg = c.cyan })
hi("Define", { fg = c.cyan })
hi("Macro", { fg = c.cyan })
hi("Type", { fg = c.yellow })
hi("StorageClass", { fg = c.yellow })
hi("Structure", { fg = c.yellow })
hi("Typedef", { fg = c.yellow })
hi("Special", { fg = c.cyan })
hi("SpecialChar", { fg = c.cyan })
hi("Delimiter", { fg = c.fg_light })
hi("Underlined", { fg = c.blue, underline = true })
hi("Error", { fg = c.red })
hi("Todo", { fg = c.bg, bg = c.yellow, bold = true })

-- Treesitter (liens vers les groupes de base ci-dessus)
hi("@variable", { fg = c.fg })
hi("@variable.builtin", { fg = c.red })
hi("@variable.parameter", { fg = c.fg_light })
hi("@constant", { link = "Constant" })
hi("@constant.builtin", { fg = c.orange })
hi("@string", { link = "String" })
hi("@number", { link = "Number" })
hi("@boolean", { link = "Boolean" })
hi("@function", { link = "Function" })
hi("@function.builtin", { fg = c.blue })
hi("@method", { link = "Function" })
hi("@constructor", { fg = c.yellow })
hi("@keyword", { link = "Keyword" })
hi("@keyword.function", { fg = c.magenta })
hi("@keyword.return", { fg = c.magenta })
hi("@conditional", { link = "Conditional" })
hi("@repeat", { link = "Repeat" })
hi("@type", { link = "Type" })
hi("@type.builtin", { fg = c.yellow })
hi("@property", { fg = c.fg })
hi("@field", { fg = c.fg })
hi("@parameter", { fg = c.fg_light })
hi("@comment", { link = "Comment" })
hi("@punctuation.delimiter", { fg = c.fg_light })
hi("@punctuation.bracket", { fg = c.fg_light })
hi("@tag", { fg = c.magenta })
hi("@tag.attribute", { fg = c.yellow })
hi("@tag.delimiter", { fg = c.fg_light })

-- LSP semantic tokens (fallback simple, lien direct vers les groupes ts)
hi("@lsp.type.class", { link = "Type" })
hi("@lsp.type.interface", { link = "Type" })
hi("@lsp.type.enum", { link = "Type" })
hi("@lsp.type.parameter", { link = "@variable.parameter" })
hi("@lsp.type.variable", { link = "@variable" })
hi("@lsp.type.function", { link = "Function" })
hi("@lsp.type.method", { link = "Function" })
