require("vim-keymaps")
require("kb-layout")

local cwd = vim.fn.getcwd()
if cwd:match(".*life$") or cwd:match(".*life/") then
    require("spaces.life")
end

require("lazy-config")


vim.cmd("colorscheme catppuccin")
vim.opt.colorcolumn = "89"

-- Disable Treesitter highlighting.
vim.cmd("TSDisable highlight")

-- Configure LSP diagnostics display
vim.diagnostic.config({
    virtual_text = false,   -- Do not show error messages inline
    signs = true,           -- Show signs in the gutter
    underline = false,      -- Do not underline errors
    update_in_insert = false, -- Don't update diagnostics while typing
    severity_sort = true,   -- Sort by severity
})

-- Set filetype for .jinja files to enable markdown rendering
vim.filetype.add({
    extension = {
        jinja = "markdown",
    },
})
