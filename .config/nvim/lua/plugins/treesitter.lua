return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup()

      -- 安装指定的 parsers
      require("nvim-treesitter").install({
        "c", "vim", "vimdoc", "query", "elixir", "heex", "javascript", "html", "lua",
      })

      -- 高亮：对所有 FileType 自动启用 treesitter 高亮
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })

      -- 缩进（实验性）
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
