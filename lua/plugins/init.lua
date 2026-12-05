require "plugins.lsp"
require "plugins.colors"
require "plugins.pick"
require "plugins.treesitter"
require "plugins.noice"
require "plugins.md"

vim.pack.add {
    "https://github.com/Exafunction/windsurf.vim",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/jmattaa/fire.nvim",
}

require "fire".setup {}
require "nvim-autopairs".setup {}
