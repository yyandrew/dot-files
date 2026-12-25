return {
  'terryma/vim-multiple-cursors',
  'kyazdani42/nvim-web-devicons',
  'kyazdani42/nvim-tree.lua',
  -- colorscheme
  'joshdick/onedark.vim',
  'morhetz/gruvbox',
  'dracula/vim',
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  -- 'Yggdroot/indentLine',
  'scrooloose/nerdcommenter',
  'nvim-lualine/lualine.nvim',
  'nvim-lua/plenary.nvim',
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      {
        "nvim-telescope/telescope-live-grep-args.nvim",
        version = "^1.0.0",
      },
    }
  },
  'hrsh7th/cmp-nvim-lsp',
  'hrsh7th/cmp-buffer',
  'hrsh7th/cmp-path',
  'hrsh7th/cmp-cmdline',
  'hrsh7th/nvim-cmp',
  'hrsh7th/vim-vsnip',
  'hrsh7th/cmp-vsnip',
  'SirVer/ultisnips',
  'honza/vim-snippets',
  'quangnguyen30192/cmp-nvim-ultisnips',
  'williamboman/mason.nvim',
  'williamboman/mason-lspconfig.nvim',
  'neovim/nvim-lspconfig',
  "glepnir/lspsaga.nvim",
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate'
  },
  'nvim-treesitter/nvim-treesitter-textobjects',
  'mfussenegger/nvim-dap',
  {
    'smoka7/hop.nvim',
    config = function()
      -- you can configure Hop the way you like here; see :h hop-config
      require 'hop'.setup { keys = 'etovxqpdygfblzhckisuran' }
    end
  },
  {
    "kylechui/nvim-surround",
    version = "*", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({
        -- Configuration here, or leave empty to use defaults
      })
    end
  },
  'tpope/vim-rails',
  {
    "kdheepak/lazygit.nvim",
    -- optional for floating window border decoration
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
  'tpope/vim-bundler',
  {
    'windwp/nvim-autopairs',
    event = "InsertEnter",
    config = true
    -- use opts = {} for passing setup options
    -- this is equivalent to setup({}) function
  },
  -- 'ngmy/vim-rubocop',
  'mattn/emmet-vim',
  'editorconfig/editorconfig-vim',
  'airblade/vim-gitgutter',
  'rhysd/git-messenger.vim',
  'f-person/git-blame.nvim',
  'tpope/vim-repeat',
  'mxw/vim-jsx',
  -- 'github/copilot.vim',
  'junegunn/vim-peekaboo',
  'tpope/vim-abolish',
  { 'kkoomen/vim-doge',              build = ":call doge#install()" },
  'tpope/vim-sleuth',
  'preservim/vimux',
  'vim-test/vim-test',
  {
    'Exafunction/windsurf.vim',
    event = 'BufEnter'
  },
  'tpope/vim-speeddating',
  {
    "rareitems/anki.nvim",
    -- lazy -- don't lazy it, it tries to be as lazy possible and it needs to add a filetype association
    opts = {
      {
        -- this function will add support for associating '.anki' extension with both 'anki' and 'tex' filetype.
        tex_support = false,
        models = {
          -- Here you specify which notetype should be associated with which deck
          ["Basic"] = "my_test",
        },
      }
    }
  },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      anti_conceal = { enabled = false },
      file_types = { "markdown", "opencode_output" },
      overrides = {
        filetype = {
          opencode_output = {
            code = { style = "normal" }, -- 去掉语言标签和 "lua████" 实心条，只留干净的代码底色（不影响普通 md）
          },
        },
      },
    },
    ft = { "markdown", "opencode_output" },
  },
  { "folke/neodev.nvim", opts = {} },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
    keys = {
      { "<leader>a",  nil,                              desc = "AI/Claude Code" },
      { "<leader>ac", "<cmd>ClaudeCode<cr>",            desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>",       desc = "Focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>",   desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>",       desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>",        mode = "v",                  desc = "Send to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
      },
      -- Diff management
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>",   desc = "Deny diff" },
    },
  },
  {
    "NickvanDyke/opencode.nvim",
    enabled = false, -- 暂时禁用，测试 sudo-tee/opencode.nvim（两者 Lua 模块同名不能同时启用）
    dependencies = {
      -- Used for snacks.terminal to toggle the opencode TUI.
      ---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
      { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
    },
    config = function()
      ---@type opencode.Opts
      vim.g.opencode_opts = {}

      -- Required for automatic buffer reload.
      vim.o.autoread = true

      -- Mention current file in the OpenCode prompt (reads from disk, save first).
      vim.keymap.set("n", "<leader>oa", function()
        local path = vim.api.nvim_buf_get_name(0)
        if path ~= "" then require("opencode").mention( path) end
      end, { desc = "Mention current file to opencode" })

      -- Toggle opencode TUI via snacks.terminal.
      vim.keymap.set({ "n", "t" }, "<leader>ot", function() require('snacks.terminal').toggle('opencode', { cwd = vim.fn.getcwd(), win = { position = 'right', enter = false } }) end, { desc = "Toggle opencode" })

      -- Mention motion / selection / current line to OpenCode.
      vim.keymap.set({ "n", "x" }, "<leader>oo", function() return require("opencode").operator() end,
        { desc = "Mention range to opencode", expr = true })
      vim.keymap.set("n", "<leader>ooo", function() return require("opencode").operator() .. "_" end,
        { desc = "Mention line to opencode", expr = true })

      vim.keymap.set("n", "+", "<C-a>", { desc = "Increment under cursor", noremap = true })
      vim.keymap.set("n", "-", "<C-x>", { desc = "Decrement under cursor", noremap = true })
    end,
  },
  {
    "sudo-tee/opencode.nvim",
    name = "sudo-opencode.nvim", -- 独立目录名，避免和 NickvanDyke/opencode.nvim 同名合并
    dependencies = {
      "MeanderingProgrammer/render-markdown.nvim",
    },
    opts = {
      ui = {
        position = "right",
        output = {
          compact_assistant_headers = 'minimal', -- 连续同 agent 回复不再重复画分隔线和头部；可设 'hidden' 更干净
          tools = {
            show_output = false,            -- 工具详情默认折叠收起（保留标题，za 展开）
            show_reasoning_output = false,  -- 思考过程默认折叠收起
            use_folds = true,               -- 想连折叠块都不生成、只留标题，就改成 false
            folding_threshold = 10,         -- 若开启上面的 show_*，超过约 10 行就折叠（默认 25）
            streaming_preview_lines = 0,    -- 流式输出时折叠区末尾不额外露出一行预览（默认 1）
          },
          max_messages = 20,                -- 初始只渲染最近 20 条（默认 nil 不限制）
        },
      },
      keymap = {
        editor = {
          ["<leader>oa"] = { "open_input", desc = "Ask OpenCode" },
          ["<leader>ot"] = { "toggle", desc = "Toggle OpenCode panel" },
        },
      },
    },
    config = function(_, opts)
      require("opencode").setup(opts)
      -- sudo-tee 只注册了 markdown 语言映射但没调用 treesitter.start，这里补上（隐藏 ** / 反引号 / 链接括号并开启代码语法高亮）
      local function start_markdown_ts(buf)
        if vim.api.nvim_buf_is_valid(buf) and not vim.treesitter.highlighter.active[buf] then
          pcall(vim.treesitter.start, buf, "markdown")
        end
      end

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "opencode_output",
        callback = function(ev)
          start_markdown_ts(ev.buf)
        end,
      })

      -- 兼容已打开的旧输出 buffer（比如不重启发 :source 配置时）
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[buf].filetype == "opencode_output" then
          start_markdown_ts(buf)
        end
      end
    end,
  }
}
