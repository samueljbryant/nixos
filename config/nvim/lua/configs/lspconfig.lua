require("nvchad.configs.lspconfig").defaults()

local servers = { "asm_lsp", "basedpyright", "cssls", "ruff", "lua_ls", "ty", "clangd", "rust_analyzer", "bashls",
  "gopls",
  "texlab", "cmake-language-server", "ts_ls", "eslint", "ctags_ls", "sc_lsp", "nil_ls", "zls", "ols", "lem_ls",
  "omnisharp", "roc_ls",
}
local lspconfig = vim.lsp.config
local luarocks_lib = {}
local seen_lua_paths = {}

-- get the luarocks path dynamically
local luarocks_path_list = vim.fn.system("luarocks path --lr-path")
for i in string.gmatch(luarocks_path_list, "([^;]+)") do
  local path = string.match(i, "([^?]+)")
  if seen_lua_paths[path] == nil then
    table.insert(luarocks_lib, path)
    seen_lua_paths[path] = true
  end
end



-- lspconfig("ctags_ls", {
--   cmd = { "ctags-lsp", "--tagfile", vim.fn.expand("~/.cache/nvim/scnvim/tags") },
--   filetypes = { "supercollider", "scd", "sc" },
-- })

local caps = vim.lsp.protocol.make_client_capabilities()
caps.workspace.didChangeWatchedFiles.dynamicRegistration = true

-- Resolve sc_lsp from PATH so the in-development binary comes from the project's
-- direnv/flake dev shell (see templates/supercollider). Only attach where a
-- SuperCollider.toml marks the root, i.e. dirs bootstrapped with `initsc`.
lspconfig("sc_lsp", {
  cmd = { "sc_lsp" },
  capabilities = caps,
  filetypes = { "supercollider", "scd", "sc" },
  root_markers = { "SuperCollider.toml" },
})

-- Resolve lem-language-server from PATH so it comes from the project's
-- direnv/flake dev shell (see templates/common-lisp), which also documents
-- the one-time global `ros`/qlot setup the binary needs.
lspconfig("lem_ls", {
  cmd = { "lem-language-server", "--stdio" },
  filetypes = { "lisp" },
  root_markers = { ".git" },
})

-- Roc ships its LSP as a subcommand of the `roc` binary (`roc experimental-lsp`),
-- not as a standalone `roc_language_server`, which is what the default config expects.
lspconfig("roc_ls", {
  cmd = { "roc", "experimental-lsp" },
  filetypes = { "roc" },
  root_markers = { ".git" },
})

lspconfig("lua_ls", {
  settings = {
    Lua = {
      runtime = "LuaJIT",
      diagnostics = {
        globals = { "love" },
      },
      workspace = { library = luarocks_lib }
    }
  }
})

lspconfig("ruff", {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
})

lspconfig("ty", {
  cmd = { "ty", "server" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
})

lspconfig("c3_lsp", {
  cmd = { "c3-lsp" },
})

lspconfig("clangd", {
  -- cmd = { "clangd", "--extra-arg=-std=c32" },
})

lspconfig("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = {
        command = "clippy",
      },
      -- cargo = {
      -- target = "wasm32-unknown-unknown",
      -- }
    },
  },
})

lspconfig("bashls", {
  settings = {
    cmd = { "bash-language-server", "start" },
    filetypes = { "bash", "sh" }
  }
})



lspconfig("nil_ls", {
  settings = {
    ["nil"] = {
      nix = { flake = { autoArchive = true, autoEvalInputs = false } },
    },
  },
})

lspconfig("eslint", {
  cmd = { "vscode-eslint-language-server", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { "eslint.config.js", "eslint.config.mjs", ".eslintrc.js", ".eslintrc.json", ".eslintrc", "package.json" },
  settings = {
    validate = "on",
    format = false,
  },
})

-- NvChad's auto signature-help installs a TextChangedI autocmd that calls
-- vim.lsp.buf.signature_help. For servers that don't implement
-- textDocument/signatureHelp (e.g. roc_ls) this spams
-- 'method "textDocument/signatureHelp" is not supported'. Guard the call so it
-- only fires when an attached client actually supports the method.
local orig_signature_help = vim.lsp.buf.signature_help
vim.lsp.buf.signature_help = function(...)
  local bufnr = vim.api.nvim_get_current_buf()
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
    if client:supports_method("textDocument/signatureHelp") then
      return orig_signature_help(...)
    end
  end
end

vim.lsp.enable(servers)
