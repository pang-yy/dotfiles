return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
        local status, ts_config = pcall(require, "nvim-treesitter.configs")
        if not status then
            return
        end

        ts_config.setup({
            ensure_installed = { 
                "lua", "c", "cpp", "markdown", "java", 
                "javascript", "json", "python", "vim", "vimdoc", "query" 
            },
            sync_install = false,
            highlight = { enable = true },
            indent = { enable = true },
        })
    end
}