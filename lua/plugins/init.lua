require "plugins.lsp"
require "plugins.colors"
require "plugins.pick"
require "plugins.treesitter"
require "plugins.md"

vim.pack.add {
    "https://github.com/Exafunction/windsurf.vim",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/jmattaa/fire.nvim",
    "https://github.com/folke/zen-mode.nvim",
    "https://github.com/preservim/vim-pencil",
}

require "fire".setup {}
require "nvim-autopairs".setup {}
