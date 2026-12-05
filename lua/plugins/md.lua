vim.pack.add {
    "https://github.com/MeanderingProgrammer/render-markdown.nvim"
}

require("render-markdown").setup({
    enabled = true,
    render_modes = true,
    anti_conceal = {
        enabled = false,
    },

    heading = {
        icons = { "", "", "", "", "", "" },
        signs = { "" },
        backgrounds = {
            "RenderMarkdownH1Bg",
            "RenderMarkdownH2Bg",
            "RenderMarkdownH3Bg",
            "RenderMarkdownH4Bg",
            "RenderMarkdownH5Bg",
            "RenderMarkdownH6Bg",
        },
        foregrounds = {
            "RenderMarkdownH1",
            "RenderMarkdownH2",
            "RenderMarkdownH3",
            "RenderMarkdownH4",
            "RenderMarkdownH5",
            "RenderMarkdownH6",
        },
    },
})
