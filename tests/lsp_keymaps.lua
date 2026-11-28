local expected = {
  { mode = "n", lhs = "gd", handler = "definition" },
  { mode = "n", lhs = "gr", handler = "references" },
  { mode = "n", lhs = "gi", handler = "implementation" },
  { mode = "n", lhs = "<leader>r", handler = "rename" },
  { mode = "n", lhs = "<leader>a", handler = "code_action" },
  { mode = "n", lhs = "K", handler = "hover" },
  { mode = "i", lhs = "<C-k>", handler = "signature_help" },
  { mode = "n", lhs = "<leader>F", handler = "format" },
}

local calls = {}
local format_options

for _, mapping in ipairs(expected) do
  if mapping.handler ~= "format" then
    vim.lsp.buf[mapping.handler] = function()
      calls[#calls + 1] = mapping.handler
    end
  end
end

require("conform").format = function(options)
  format_options = options
end

local buffer = vim.api.nvim_create_buf(false, true)
vim.api.nvim_set_current_buf(buffer)
vim.api.nvim_exec_autocmds("LspAttach", {
  buffer = buffer,
  data = { client_id = 1 },
})

for _, mapping in ipairs(expected) do
  local keymap = vim.fn.maparg(mapping.lhs, mapping.mode, false, true)

  assert(keymap.buffer == 1, mapping.lhs .. " is not buffer-local")
  assert(type(keymap.callback) == "function", mapping.lhs .. " has no Lua callback")

  keymap.callback()

  if mapping.handler == "format" then
    assert(vim.deep_equal(format_options, {
      async = true,
      lsp_format = "fallback",
    }), mapping.lhs .. " passes the wrong Conform options")
  else
    assert(calls[#calls] == mapping.handler, mapping.lhs .. " calls the wrong LSP handler")
  end
end
