local parsers = {
  "astro",
  "css",
  "html",
  "javascript",
  "json",
  "markdown",
  "markdown_inline",
  "sql",
  "tsx",
  "typescript",
  "yaml",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if lang and vim.tbl_contains(parsers, lang) then
          pcall(vim.treesitter.start, args.buf, lang)
        end
      end,
    })
  end,
}
