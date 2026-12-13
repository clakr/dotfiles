local lockfiles = { "pnpm-lock.yaml", "package-lock.json", "yarn.lock", "bun.lock", "bun.lockb" }
local formatters = { oxfmt = true, lua_ls = true }

local function uses_native_typescript(bufnr)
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

    local oxfmt_root = assert(assert(vim.lsp.config.oxfmt).root_dir)
    vim.lsp.config("oxfmt", {
      root_dir = function(bufnr, on_dir)
        local found
        oxfmt_root(bufnr, function(dir)
          found = dir
        end)
        on_dir(found or vim.fs.root(bufnr, { lockfiles, { ".git" } }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
      end,
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          format = {
            defaultConfig = {
              align_array_table = "false",
              align_continuous_assign_statement = "false",
              align_continuous_rect_table_field = "false",
            },
          },
        },
      },
    })

    require("mason-lspconfig").setup({
      ensure_installed = {
        "vtsls", "astro", "tailwindcss", "cssls", "jsonls", "yamlls", "marksman", "html", "lua_ls", "oxfmt",
      },
    })

    vim.api.nvim_create_autocmd("BufWritePre", {
      callback = function(args)
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })) do
          if formatters[client.name] then
            vim.lsp.buf.format({ bufnr = args.buf, id = client.id })
            return
          end
        end
      end,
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
