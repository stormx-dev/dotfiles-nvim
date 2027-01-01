return {
    {
        "lervag/vimtex",
        lazy = false,

        init = function()
            -- PDF viewer
            vim.g.vimtex_view_method = "mupdf"

            -- LaTeX compiler
            vim.g.vimtex_compiler_method = "latexmk"
        end,
    },
}
