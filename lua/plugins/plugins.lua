-- ~/.config/nvim/lua/plugins/init.lua
return {
  { "folke/lazy.nvim" },

  { "nvim-tree/nvim-tree.lua", opts = { view = { width = 30, signcolumn = "yes"}}},

  { "mason-org/mason.nvim", opts = {}, },

  { "mason-org/mason-lspconfig.nvim",
    dependencies = {"neovim/nvim-lspconfig",},
    opts = {},
  },

  { "navarasu/onedark.nvim",
    opts   = { style = 'darker' },
    config = function(_, opts)
      require('onedark').setup(opts)
      require('onedark').load()
    end
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    ---@module "ibl"
    ---@type ibl.config
    opts = {},
  },

  { "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim",},
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
    },
    opts = {
      defaults = {
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
        prompt_prefix = " 🔍 ",
        selection_caret = "> ",
        file_ignore_patterns = { "node_modules" },
      },
    },
  },

  -- nvim-treesitter `main` is a full rewrite for Neovim 0.12+ (the old `master`
  -- branch is frozen and breaks on 0.12+ with "attempt to call method 'range'").
  -- Requires: tree-sitter-cli >= 0.26.1 (built with cargo, NOT npm) and a C compiler.
  -- It does not support lazy-loading, and highlighting/indent are opt-in per
  -- filetype (below) instead of the old `opts.highlight.enable`.
  { "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup({})

      -- No-op for parsers that are already installed.
      ts.install({
        "bash", "vim", "vimdoc", "json", "yaml", "toml", "dockerfile",
        "lua", "go", "gomod", "python", "javascript", "typescript", "rust",
        "markdown", "markdown_inline", "helm", "hcl", "terraform", "sql",
        "templ", "make", "diff",
      })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          -- Fails quietly for filetypes without an installed parser.
          if not pcall(vim.treesitter.start, args.buf) then
            return
          end
          local lang = vim.treesitter.language.get_lang(args.match) or args.match
          if vim.treesitter.query.get(lang, "indents") then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },


  {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach", -- lazy load on LSP attach
    keys = function()
      local opts = { silent = true, noremap = true }

      return {
        -- Diagnostics
        { "[e", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts },
        { "]e", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts },
        { "<leader>cd", "<cmd>Lspsaga show_line_diagnostics<CR>", opts },
        { "<leader>ce", "<cmd>Lspsaga show_buf_diagnostics<CR>", opts },
        -- Code actions
        { "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts },
        -- Breadcrumb toggle (toggle winbar)
        { "<leader>tb", "<cmd>Lspsaga winbar_toggle<CR>", opts },
      }
    end,
    opts = {
      ui = {
        border = "rounded",
        title = true,
        code_action = "💡", -- icon for available actions
      },
      lightbulb = {
        enable = true,
        sign = true,
        virtual_text = false,
      },
      symbol_in_winbar = {
        enable = true, -- <-- breadcrumbs
        separator = "  ",
        hide_keyword = true,
        show_file = true,
        folder_level = 1,
        color_mode = true,
      },
      diagnostic = {
        show_code_action = true,
        jump_num_shortcut = true,
        show_source = true,
        max_width = 0.7,
        max_height = 0.6,
        keys = {
          exec_action = "o",
          quit = "q",
          toggle_or_jump = "<CR>",
        },
      },
      code_action = {
        num_shortcut = true,
        show_server_name = true,
        extend_gitsigns = true,
        keys = {
          quit = "q",
          exec = "<CR>",
        },
      },
    },
  },
}
