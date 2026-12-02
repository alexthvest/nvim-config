vim.pack.add({
  {
    src = "https://github.com/hat0uma/csvview.nvim",
  },
}, {
  confirm = false,
})

require("csvview").setup({})
