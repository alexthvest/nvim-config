vim.pack.add({
  {
    src = "https://github.com/hat0uma/csvview.nvim",
  },
}, {
  confirm = false,
})

require("csvview").setup({
  view = {
    display_mode = "border",
    spacing = { left = 1, right = 1 },
  },
})
