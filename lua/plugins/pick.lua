vim.pack.add {
    "https://github.com/echasnovski/mini.pick",
}


local MiniPick = require "mini.pick"
MiniPick.setup {
    mappings = {
        mark_all = "<C-a>",       -- default
        choose_marked = "<M-CR>", -- default
        open_quickfix_list = {
            char = "<C-q>",
            func = function()
                vim.api.nvim_feedkeys(
                    vim.api.nvim_replace_termcodes("<C-a>", true, false, true),
                    'n',
                    true
                )
                vim.api.nvim_feedkeys(
                    vim.api.nvim_replace_termcodes("<M-CR>", true, false, true),
                    'n',
                    true
                )
            end
        }
    },
}

vim.keymap.set("n", "<leader>ff", ":Pick files<CR>")
vim.keymap.set("n", "<leader>fg", ":Pick grep_live<CR>")
vim.keymap.set("n", "<leader>fh", ":Pick help<CR>")
vim.keymap.set("n", "<leader>fG", ":Pick files tool='git'<CR>")

-- uncommited files
vim.keymap.set("n", "<leader>fu", function()
    local items = vim.fn.systemlist("git diff --name-only")

    if #items == 0 then
        vim.notify("No uncommitted files", vim.log.levels.INFO)
        return
    end

    -- filter out current file
    local current = vim.fn.fnamemodify(vim.fn.expand("%"), ":.")
    items = vim.tbl_filter(function(file)
        return file ~= current
    end, items)

    MiniPick.start({
        source = {
            items = items,
            name = "Uncommited files",
        }
    })
end)

-- pick cd
-- pics a directory moves into it and opens netrw
vim.keymap.set("n", "<leader>cd", function()
    local dir = vim.fn.getcwd()

    local function get_items(path)
        local names = vim.fn.systemlist({ "lsr", path })
        if vim.v.shell_error ~= 0 then
            vim.notify("couldn't lsr " .. path, vim.log.levels.WARN)
            names = {}
        end

        local items = {}
        for _, name in ipairs(names) do
            local full = vim.fs.joinpath(path, name)
            if vim.fn.isdirectory(full) == 1 then
                table.insert(items, { text = name .. "/", path = full })
            end
        end
        return items
    end

    local function title(path)
        return vim.fn.fnamemodify(path, ":~")
    end

    MiniPick.start({
        source = {
            items = get_items(dir),
            name = title(dir),
            choose = function(item)
                if not item then return end

                -- "./" means: pick the directory we're in
                if item.text == "./" and dir then
                    vim.cmd.cd(vim.fn.fnameescape(dir))
                    vim.cmd.Explore(vim.fn.fnameescape(dir))
                    return
                end

                -- otherwise move into it (or up) and keep the picker open
                dir = item.path
                MiniPick.set_picker_items(get_items(dir))
                MiniPick.set_picker_query({})
                MiniPick.set_picker_opts({ source = { name = title(dir) } })
                return true
            end,
        },
    })
end)
