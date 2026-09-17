return {
  {
    dir = vim.fn.expand("~/.config/omarchy/themes/bark"),
    name = "bark-theme",
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "bark",
    },
  },
}
