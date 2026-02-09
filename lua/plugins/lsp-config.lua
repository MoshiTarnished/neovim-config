  return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "clangd", "marksman", "svlangserver" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      vim.lsp.config("lua_ls", {
        capabilities = capabilities
      })

      vim.lsp.config("clangd", {
        capabilities = capabilities,
        cmd = {
          "clangd",
          "--query-driver=C:/msys64/mingw64/bin/g++.exe",
        },
        init_options = {
          fallbackFlags = {
            "--target=x86_64-w64-mingw32",
            "-D__CLANG_MAX_ALIGN_T_DEFINED",
            "-IC:/msys64/mingw64/include/c++/14.1.0",
            "-IC:/msys64/mingw64/include/c++/14.1.0/x86_64-w64-mingw32",
            "-IC:/msys64/mingw64/include/c++/14.1.0/backward",
            "-IC:/msys64/mingw64/lib/gcc/x86_64-w64-mingw32/14.1.0/include",
            "-IC:/msys64/mingw64/include",
          },
        },
      })
      vim.lsp.config("marksman", {
        capabilities = capabilities
      })
      vim.keymap.set("n", "I", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}

