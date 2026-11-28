vim.pack.add({
  {
    src = "https://github.com/folke/snacks.nvim",
  },
  {
    src = "https://github.com/stevearc/oil.nvim",
  },
}, {
  confirm = false,
})

require("snacks").setup({
  picker = {
    enabled = true,
    layout = "ivy_split",
    sources = {
      select = {
        kinds = {
          codeaction = {
            layout = { preset = "ivy", preview = false },
          },
        },
      },
    },
    win = {
      input = {
        b = {
          minicompletion_disable = true,
        },
      },
    },
  },
  image = {
    enabled = true,
  },
})

require("oil").setup({
  default_file_explorer = true,
  watch_for_changes = true,
  view_options = {
    show_hidden = true
  }
})

vim.keymap.set("n", "<leader>f", function()
  require("snacks").picker.files()
end, {
  desc = "Find files",
})

vim.keymap.set("n", "<leader>h", function()
  require("snacks").picker.grep()
end, {
  desc = "Find files",
})

vim.keymap.set("n", "<leader>e", function()
  require("snacks").picker.diagnostics({ filter = { cwd = false } })
end, {
  desc = "Browse diagnostics",
})

vim.keymap.set("n", "-", function()
  require("oil").open()
end, {
  desc = "Open parent directory",
})

vim.keymap.set("n", "<leader>d", function()
  require("oil").open()
end, {
  desc = "Open directory",
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function(event)
    vim.keymap.set("n", "q", "<cmd>close<CR>", {
      buffer = event.buf,
      desc = "Close list window",
    })
  end,
})

vim.keymap.set({ "n", "x" }, "<Esc>", "<Esc><cmd>nohlsearch<CR>", {
  desc = "Clear selection and search highlighting",
})
