local function activate_search_highlight()
  vim.api.nvim_buf_set_lines(0, 0, -1, false, {
    "target one",
    "target two",
  })
  vim.o.hlsearch = true
  vim.fn.setreg("/", "target")
  vim.cmd("normal! gg0n")

  assert(vim.v.hlsearch == 1, "test setup did not activate search highlighting")
end

local function press_escape()
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "xt", false)
end

activate_search_highlight()
vim.cmd("normal! vll")
assert(vim.fn.mode() == "v", "test setup did not enter Visual mode")

press_escape()
assert(vim.fn.mode() == "n", "Escape did not leave Visual mode")
assert(vim.v.hlsearch == 0, "Escape did not clear search highlighting from Visual mode")

activate_search_highlight()
press_escape()
assert(vim.v.hlsearch == 0, "Escape did not clear search highlighting from Normal mode")
