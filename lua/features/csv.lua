vim.pack.add({
  {
    src = "https://github.com/hat0uma/csvview.nvim",
  },
}, {
  confirm = false,
})

local csvview = require("csvview")

csvview.setup({
  view = {
    display_mode = "border",
    spacing = { left = 1, right = 1 },
  },
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("CsvViewAutoEnable", { clear = true }),
  pattern = "csv",
  callback = function(event)
    csvview.enable(event.buf)
  end,
})
