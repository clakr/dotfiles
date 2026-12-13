local function uses_native_typescript(bufnr)
  local lockfiles = { "pnpm-lock.yaml", "package-lock.json", "yarn.lock", "bun.lock", "bun.lockb" }
  local root = vim.fs.root(bufnr, { lockfiles, { ".git" } })
  local ok, pkg = pcall(vim.fn.readfile, (root or "") .. "/node_modules/typescript/package.json")
  if not root or not ok then
    return false
  end
  local version = vim.json.decode(table.concat(pkg, "\n")).version
  return tonumber(version:match("^(%d+)")) >= 7
end

local function only_when(native)
  return function(server)
    local default = assert(vim.lsp.config[server])
    local root_dir = assert(default.root_dir)
    vim.lsp.config(server, {
      cmd = default.cmd,
      root_dir = function(bufnr, on_dir)
        if uses_native_typescript(bufnr) == native then
          root_dir(bufnr, on_dir)
        end
      end,
    })
  end
end

return {
  "mason-org/mason-lspconfig.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
  config = function()
    only_when(true)("tsc")
    only_when(false)("vtsls")
    vim.lsp.enable("tsc")

    require("mason-lspconfig").setup({
      ensure_installed = { "vtsls", "astro", "tailwindcss", "cssls", "jsonls", "yamlls", "marksman", "html", "lua_ls" },
    })

    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        if client:supports_method("textDocument/completion") then
          vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
        end
      end,
    })
  end,
}
