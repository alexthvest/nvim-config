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
    sticky_columns = { enabled = true, count = 1 },
  },
  keymaps = {
    jump_next_field_start = { "<Tab>", mode = { "n", "x" } },
    jump_prev_field_start = { "<S-Tab>", mode = { "n", "x" } },
  },
})

local group = vim.api.nvim_create_augroup("CsvViewConfig", { clear = true })

local function highlight_header()
  vim.api.nvim_set_hl(0, "CsvViewHeaderLine", { link = "PmenuSel" })
end

highlight_header()

vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = highlight_header,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "csv",
  callback = function(event)
    csvview.enable(event.buf)
  end,
})
