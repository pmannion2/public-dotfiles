-- Core Neovim options
local opt = vim.opt

-- General
opt.mouse = "a"                          -- Enable mouse mode
opt.clipboard = "unnamedplus"            -- Sync clipboard between OS and Neovim
opt.completeopt = "menu,menuone,noselect" -- Completion options
opt.conceallevel = 0                     -- Hide * markup for bold and italic

-- UI
opt.number = true                        -- Print line number
opt.relativenumber = true                -- Relative line numbers
opt.signcolumn = "yes"                   -- Always show the signcolumn
opt.wrap = false                         -- Display lines as one long line
opt.scrolloff = 8                        -- Minimal number of screen lines to keep above and below the cursor
opt.sidescrolloff = 8                    -- The minimal number of screen columns either side of cursor if wrap is `false`
opt.cursorline = true                    -- Highlight the current line
opt.splitbelow = true                    -- Force all horizontal splits to go below current window
opt.splitright = true                    -- Force all vertical splits to go to the right of current window
opt.termguicolors = true                 -- Set termguicolors to enable highlight groups

-- Search
opt.hlsearch = false                     -- Set highlight on search
opt.incsearch = true                     -- Show search matches as you type
opt.ignorecase = true                    -- Case insensitive searching
opt.smartcase = true                     -- Case-sensitive if \C or capital in search

-- Tabs & Indentation  
opt.tabstop = 2                          -- Number of spaces tabs count for
opt.shiftwidth = 2                       -- Size of an indent
opt.softtabstop = 2                      -- Number of spaces tabs count for in insert mode
opt.expandtab = true                     -- Use spaces instead of tabs
opt.smartindent = true                   -- Insert indents automatically
opt.breakindent = true                   -- Enable break indent
opt.shiftround = true                    -- Round indent to multiple of 'shiftwidth'

-- Backup
opt.backup = false                       -- Creates a backup file
opt.writebackup = false                  -- If a file is being edited by another program, it is not allowed to be edited
opt.swapfile = false                     -- Creates a swapfile
opt.undofile = true                      -- Save undo history
opt.undodir = os.getenv("HOME") .. "/.vim/undodir" -- Set undodir

-- Update time
opt.updatetime = 250                     -- Faster completion (4000ms default)
opt.timeoutlen = 300                     -- Time to wait for a mapped sequence to complete (in milliseconds)

-- Folding
opt.foldcolumn = "1"                     -- '0' is not bad
opt.foldlevel = 99                       -- Using ufo provider need a large value
opt.foldlevelstart = 99
opt.foldenable = true

-- Other
opt.whichwrap = "bs<>[]hl"               -- Which "horizontal" keys are allowed to travel to prev/next line
opt.pumheight = 10                       -- Pop up menu height
opt.cmdheight = 1                        -- More space in the neovim command line for displaying messages
opt.showmode = false                     -- We don't need to see things like -- INSERT -- anymore
opt.showtabline = 2                      -- Always show tabs
opt.smarttab = true                      -- Make tabbing smarter will realize you have 2 vs 4
opt.fileencoding = "utf-8"               -- The encoding written to a file
opt.spelllang = { "en" }                 -- Spell check languages
opt.shortmess:append("c")                -- Don't give |ins-completion-menu| messages
opt.iskeyword:append("-")                -- Hyphenated words recognized by searches
opt.formatoptions:remove({ "c", "r", "o" }) -- Don't insert the current comment leader automatically for auto-wrapping comments
opt.runtimepath:remove("/usr/share/vim/vimfiles") -- Separate vim plugins from neovim in case vim still in use

-- Disable some builtin plugins
local disabled_built_ins = {
  "netrw",
  "netrwPlugin",
  "netrwSettings",
  "netrwFileHandlers",
  "gzip",
  "zip",
  "zipPlugin",
  "tar",
  "tarPlugin",
  "getscript",
  "getscriptPlugin",
  "vimball",
  "vimballPlugin",
  "2html_plugin",
  "logipat",
  "rrhelper",
  "spellfile_plugin",
  "matchit"
}

for _, plugin in pairs(disabled_built_ins) do
  vim.g["loaded_" .. plugin] = 1
end
